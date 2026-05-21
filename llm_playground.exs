Mix.install([
  {:req, "~> 0.5"}
])

# Fetch API key from environment
key = System.get_env("ANTHROPIC_API_KEY")

# Simple test call to Claude via the Anthropic Messages API
response =
  Req.post!(
    "https://api.anthropic.com/v1/messages",
    headers: [
      {"x-api-key", key},
      {"anthropic-version", "2023-06-01"}
    ],
    json: %{
      model: "claude-haiku-4-5-20251001",
      max_tokens: 200,
      messages: [
        %{role: "user", content: "Write a haiku about Elixir programming"}
      ]
    }
  )

IO.puts("\n--- RAW RESPONSE ---")
IO.inspect(response.body)
