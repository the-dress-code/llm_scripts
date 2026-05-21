Mix.install([
  {:req, "~> 0.5"},
  {:req_llm, "~> 1.5"}
])

# Get your API key
key = System.get_env("ANTHROPIC_API_KEY")

# Example call using ReqLLM
{:ok, response} =
  ReqLLM.generate_text(
    "anthropic:claude-haiku-4-5-20251001",
    [%{role: "user", content: "Explain Phoenix LiveView like I'm 12"}],
    api_key: key
  )

IO.puts("\n--- RAW RESPONSE ---")
IO.inspect(response)

IO.puts("\n--- MODEL OUTPUT ---")
IO.inspect(ReqLLM.Response.text(response))
