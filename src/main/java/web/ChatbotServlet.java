package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;
import java.net.*;
import org.json.*;

@WebServlet("/chatbot")
public class ChatbotServlet extends HttpServlet {

    private static final String API_KEY = "AIzaSyCEJ_PfBgPbf-lTJ4guzPYxWJCd31T6U7E"; // ⚠️ Ne jamais exposer publiquement
    private static final String ENDPOINT = "https://generativelanguage.googleapis.com/v1/models/gemini-1.5-flash:generateContent?key=" + API_KEY;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String message = request.getParameter("message");
        String botResponse = "";

        try {
            String jsonInput = """
            {
                "contents": [
                    {
                        "parts": [
                            { "text": "%s" }
                        ]
                    }
                ]
            }
            """.formatted(message.replace("\"", "\\\""));

            URL url = new URL(ENDPOINT);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setDoOutput(true);
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");

            try (OutputStream os = conn.getOutputStream()) {
                os.write(jsonInput.getBytes());
            }

            StringBuilder responseStr = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()))) {
                String line;
                while ((line = br.readLine()) != null) {
                    responseStr.append(line);
                }
            }

            JSONObject json = new JSONObject(responseStr.toString());
            botResponse = json.getJSONArray("candidates")
                    .getJSONObject(0)
                    .getJSONObject("content")
                    .getJSONArray("parts")
                    .getJSONObject(0)
                    .getString("text");

        } catch (Exception e) {
            e.printStackTrace(); // Console
            botResponse = "⚠️ Une erreur est survenue : " + e.getMessage();
        }

        request.setAttribute("question", message);
        request.setAttribute("reponse", botResponse);
        request.getRequestDispatcher("chatbot.jsp").forward(request, response);
    }
}
