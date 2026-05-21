Mix.install([
  {:req, "~> 0.5"},
  {:req_llm, "~> 1.5"}
])

# Get your API key
key = System.get_env("ANTHROPIC_API_KEY")

# Simple ReqLLM call example
{:ok, response} =
  ReqLLM.generate_text(
    "anthropic:claude-3-haiku",
    "Explain Phoenix LiveView like I'm 12",
    api_key: key
  )

IO.puts("\n--- RAW RESPONSE ---")
IO.inspect(response)

IO.puts("\n--- MODEL OUTPUT ---")
IO.inspect(ReqLLM.Response.text(response))
