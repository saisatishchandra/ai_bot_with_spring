<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gemini Chatbot</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 h-screen flex items-center justify-center">

<div class="w-full max-w-3xl bg-white shadow-2xl rounded-2xl flex flex-col h-[620px]">

    <!-- Header -->
    <div class="bg-blue-600 text-white px-6 py-4 rounded-t-2xl text-lg font-semibold">
        Gemini Chatbot
    </div>

    
    <div id="chatWindow" class="flex-1 overflow-y-auto px-4 py-4 space-y-3 bg-gray-50"></div>

    
    <div class="border-t bg-white px-4 py-3 rounded-b-2xl">
        <form id="chatForm" class="flex items-center space-x-2">
            <input id="messageInput" type="text"
                   placeholder="Type your message..."
                   class="flex-1 border px-4 py-2 rounded-lg" required />

            <button class="bg-blue-600 text-white px-4 py-2 rounded-lg">Send</button>
        </form>
    </div>

</div>

<script>
const chatWindow = document.getElementById("chatWindow");
const chatForm = document.getElementById("chatForm");
const messageInput = document.getElementById("messageInput");

function scrollToBottom() {
    chatWindow.scrollTop = chatWindow.scrollHeight;
}

function addUserMessage(text) {
    const div = document.createElement("div");
    div.className = "flex justify-end";
    div.innerHTML =
        "<div class='bg-blue-600 text-white px-4 py-2 rounded-lg'>" +
        text +
        "</div>";
    chatWindow.appendChild(div);
    scrollToBottom();
}

function addBotMessage(text) {
    const div = document.createElement("div");
    div.className = "flex items-start space-x-2";
    div.innerHTML =
        "<div class='bg-blue-600 text-white px-3 py-2 rounded-lg'>AI</div>" +
        "<div class='bg-gray-200 px-4 py-2 rounded-lg'>" +
        text +
        "</div>";
    chatWindow.appendChild(div);
    scrollToBottom();
}

chatForm.addEventListener("submit", async (e) => {
    e.preventDefault();

    const message = messageInput.value.trim();
    if (!message) return;

    
    addUserMessage(message);
    messageInput.value = "";

    try {
        const res = await fetch("/api/chat", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ message: message })
        });

        if (!res.ok) {
            addBotMessage("Error from server: " + res.status + " " + res.statusText);
            return;
        }

        const data = await res.json();


        if (!data || typeof data.response !== "string") {
            addBotMessage("Invalid JSON from server");
        } else {
            addBotMessage(data.response);
        }
    } catch (err) {
        addBotMessage("Request failed: " + err);
    }
});
</script>


</body>
</html>