ENV_FILE := .env

include $(ENV_FILE)
export

install-model:
	@if [ -n "$(MODEL)" ]; then \
		echo "Installing model: $(MODEL)"; \
		docker compose exec ollama ollama pull $(MODEL); \
	else \
		echo "Installing default model: $(MODEL_NAME)"; \
		docker compose exec ollama ollama pull $(MODEL_NAME); \
	fi

test:
	@if [ -n "$(MODEL)" ]; then \
		echo "Testing model: $(MODEL)"; \
		curl -X POST http://localhost:$(PORT)/api/generate -H "Content-Type: application/json" -d '{"model": "$(MODEL)", "prompt": "분기별 고객 매출 관련 SQL문 만들어줘. 다른 건 출력하지 말고 SQL만 출력해줘.", "stream": false}' | jq -r .response; \
	else \
		echo "Testing default model: $(MODEL_NAME)"; \
		curl -X POST http://localhost:$(PORT)/api/generate -H "Content-Type: application/json" -d '{"model": "$(MODEL_NAME)", "prompt": "분기별 고객 매출 관련 SQL문 만들어줘. 다른 건 출력하지 말고 SQL만 출력해줘.", "stream": false}' | jq -r .response; \
	fi

list-models:
	@echo "Available models:"
	@curl -s http://localhost:$(PORT)/api/tags | jq -r '.models[]?.name'

model-list:
	@echo "Available models:"
	@docker compose exec ollama ollama list

installable-models:
	@echo "Searching for available models..."
	@echo "Popular models you can install:"
	@echo "Text models:"
	@echo "  - llama3.2:1b, llama3.2:3b, llama3.2:8b"
	@echo "  - codellama:7b-instruct, codellama:13b-instruct"
	@echo "  - mistral:7b, mixtral:8x7b"
	@echo "  - gemma:2b, gemma:7b"
	@echo "VLM models:"
	@echo "  - llava:7b, llava:13b"
	@echo "  - bakllava:7b"
	@echo "  - llava-llama3:8b"
	@echo ""
	@echo "To install a model: make install-model MODEL=model_name"
	@echo "Example: make install-model MODEL=llama3.2:3b"

show-model-info:
	@if [ -n "$(MODEL)" ]; then \
		echo "Model info for: $(MODEL)"; \
		docker compose exec ollama ollama show $(MODEL); \
	else \
		echo "Usage: make show-model-info MODEL=model_name"; \
		echo "Example: make show-model-info MODEL=llama3.2:3b"; \
	fi
