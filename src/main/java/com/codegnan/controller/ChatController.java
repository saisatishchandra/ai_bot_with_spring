package com.codegnan.controller;

import java.util.Map;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.codegnan.service.ChatService;

@RestController
public class ChatController {
	
	private final ChatService cser;

	public ChatController(ChatService cser) {
		super();
		this.cser = cser;
	}
	
	@PostMapping("/api/chat")
	public Map<String,String>chat(@RequestBody Map<String,String>req){
		String message=req.get("message");
		System.out.println("USER: "+message);
		String res=cser.getResponse(message);
		System.out.println("AI: "+res);
		return Map.of("response",res);
	}
	
}
