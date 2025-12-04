package com.codegnan.service;

import org.springframework.ai.google.genai.GoogleGenAiChatModel;
import org.springframework.stereotype.Service;

@Service
public class ChatService {
	
	private final GoogleGenAiChatModel model;

	public ChatService(GoogleGenAiChatModel model) {
		super();
		this.model = model;
	}
	
	public String getResponse(String prompt) {
		return model.call(prompt);
	}
	
	
}
