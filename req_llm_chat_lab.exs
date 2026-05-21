Mix.install([
  {:req, "~> 0.5"},
  {:req_llm, "~> 1.5"}
])

# Get your API key
key = System.get_env("ANTHROPIC_API_KEY")

#   Ask for input → store it in prompt
#   Call ReqLLM.generate_text/3 → store {:ok, response}
#   Then run these two lines to print raw + text
#   Then repeat until user types "exit" or similar.

defmodule ChatLab do
  def chat_loop(key, messages) do
    prompt =
      IO.gets("\nPrompt (type 'exit' to quit): ")
      |> String.trim()

    if prompt == "exit" do
      IO.puts("Goodbye!")
    else
      # Add the user message to history
      user_message = %{role: :user, content: prompt}
      updated_messages = messages ++ [user_message]

      # Build a single string prompt for generate_text/3
      full_prompt =
        updated_messages
        |> Enum.map(fn
          %{role: :user, content: text} -> "User: #{text}"
          %{role: :assistant, content: text} -> "Assistant: #{text}"
        end)
        |> Enum.join("\n")

      # Call the LLM
      {:ok, response} =
        ReqLLM.generate_text(
          "anthropic:claude-haiku-4-5-20251001",
          full_prompt,
          api_key: key
        )

      # Extract assistant reply
      reply_text = ReqLLM.Response.text(response)
      assistant_message = %{role: :assistant, content: reply_text}
      new_history = updated_messages ++ [assistant_message]

      # Print raw + assistance text
      IO.puts("\n--- RAW RESPONSE ---")
      IO.inspect(response)
      IO.puts("\n--- MODEL OUTPUT ---")
      IO.puts(reply_text)

      # Recursive call with updated history
      chat_loop(key, new_history)
    end
  end
end

# Start the chat loop with an empty conversation
ChatLab.chat_loop(key, [])
