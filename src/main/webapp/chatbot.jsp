<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chatbot EcoShare</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #5a67d8;
            --primary-light: #818cf8;
            --primary-dark: #4c51bf;
            --secondary: #38b2ac;
            --success: #48bb78;
            --danger: #f56565;
            --warning: #ed8936;
            --light: #f7fafc;
            --dark: #2d3748;
            --gray: #718096;
            --gray-light: #e2e8f0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light);
            color: var(--dark);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 2rem;
        }

        .chat-container {
            width: 100%;
            max-width: 800px;
            height: 80vh;
            display: flex;
            flex-direction: column;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            overflow: hidden;
        }

        .chat-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            padding: 1.5rem;
            display: flex;
            align-items: center;
        }

        .chat-header i {
            font-size: 1.5rem;
            margin-right: 1rem;
        }

        .chat-header h2 {
            font-size: 1.5rem;
            font-weight: 600;
        }

        .chat-messages {
            flex: 1;
            padding: 1.5rem;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        .message {
            max-width: 80%;
            padding: 1rem 1.25rem;
            border-radius: 12px;
            line-height: 1.5;
            position: relative;
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .user-message {
            align-self: flex-end;
            background-color: var(--primary);
            color: white;
            border-bottom-right-radius: 4px;
        }

        .bot-message {
            align-self: flex-start;
            background-color: var(--gray-light);
            border-bottom-left-radius: 4px;
        }

        .error-message {
            background-color: rgba(245, 101, 101, 0.1);
            color: var(--danger);
            border-left: 3px solid var(--danger);
        }

        .message-meta {
            display: flex;
            align-items: center;
            margin-bottom: 0.5rem;
            font-size: 0.875rem;
        }

        .message-meta i {
            margin-right: 0.5rem;
        }

        .chat-input {
            padding: 1.5rem;
            border-top: 1px solid var(--gray-light);
            display: flex;
            gap: 1rem;
        }

        .chat-input input[type="text"] {
            flex: 1;
            padding: 0.75rem 1.25rem;
            border: 1px solid var(--gray-light);
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .chat-input input[type="text"]:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(90, 103, 216, 0.1);
        }

        .chat-input button {
            padding: 0.75rem 1.5rem;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
        }

        .chat-input button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(90, 103, 216, 0.3);
        }

        .chat-input button i {
            margin-right: 0.5rem;
        }

        /* Typing indicator */
        .typing-indicator {
            display: flex;
            align-items: center;
            padding: 1rem 1.25rem;
            background-color: var(--gray-light);
            border-radius: 12px;
            border-bottom-left-radius: 4px;
            align-self: flex-start;
            margin-bottom: 1rem;
            display: none;
        }

        .typing-indicator span {
            height: 8px;
            width: 8px;
            background-color: var(--gray);
            border-radius: 50%;
            display: inline-block;
            margin: 0 2px;
            animation: typing 1s infinite ease-in-out;
        }

        .typing-indicator span:nth-child(2) {
            animation-delay: 0.2s;
        }

        .typing-indicator span:nth-child(3) {
            animation-delay: 0.4s;
        }

        @keyframes typing {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-5px); }
        }

        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }
            
            .chat-container {
                height: 90vh;
            }
            
            .message {
                max-width: 90%;
            }
            
            .chat-input {
                flex-direction: column;
            }
            
            .chat-input button {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="chat-container">
        <div class="chat-header">
            <i class="fas fa-robot"></i>
            <h2>Assistant EcoShare</h2>
        </div>
        
        <div class="chat-messages">
            <!-- Welcome message -->
            <div class="message bot-message">
                <div class="message-meta">
                    <i class="fas fa-robot"></i>
                    <span>EcoBot</span>
                </div>
                <p>Bonjour ! 👋 Je suis votre assistant EcoShare. Posez-moi vos questions sur le covoiturage, les trajets disponibles ou notre service.</p>
            </div>
            
            <!-- Previous messages -->
            <c:if test="${not empty question}">
                <div class="message user-message">
                    <div class="message-meta">
                        <i class="fas fa-user"></i>
                        <span>Vous</span>
                    </div>
                    <p>${question}</p>
                </div>
            </c:if>

            <c:if test="${not empty reponse}">
                <c:choose>
                    <c:when test="${fn:startsWith(reponse, '⚠️')}">
                        <div class="message error-message">
                            <div class="message-meta">
                                <i class="fas fa-exclamation-triangle"></i>
                                <span>EcoBot</span>
                            </div>
                            <p>${reponse}</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="message bot-message">
                            <div class="message-meta">
                                <i class="fas fa-robot"></i>
                                <span>EcoBot</span>
                            </div>
                            <p>${reponse}</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </c:if>
            
            <!-- Typing indicator (hidden by default) -->
            <div class="typing-indicator" id="typingIndicator">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
        
        <form action="chatbot" method="post" class="chat-input">
            <input type="text" name="message" placeholder="Écrivez votre message ici..." required />
            <button type="submit">
                <i class="fas fa-paper-plane"></i> Envoyer
            </button>
        </form>
    </div>

    <script>
        // Scroll to bottom of chat
        const chatMessages = document.querySelector('.chat-messages');
        chatMessages.scrollTop = chatMessages.scrollHeight;
        
        // Show typing indicator when form is submitted
        const form = document.querySelector('form');
        const typingIndicator = document.getElementById('typingIndicator');
        
        form.addEventListener('submit', function() {
            typingIndicator.style.display = 'flex';
            chatMessages.scrollTop = chatMessages.scrollHeight;
        });
    </script>
</body>
</html>

    