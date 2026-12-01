package com.joinin.post.mapper;

import com.joinin.post.model.CommentByAuthorEntity;
import com.joinin.post.model.CommentByAuthorKey;
import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.LocalDateTime;
import java.util.HexFormat;

@Service
public class CommentByAuthorMapper {

    public CommentByAuthorEntity toCommentByAuthorEntity(String authorIdentity, String postIdentity,
                                                         String content) {

        LocalDateTime createdAt = LocalDateTime.now();

        return CommentByAuthorEntity.builder()
                .key(CommentByAuthorKey.builder()
                        .authorIdentity(authorIdentity)
                        .createdAt(createdAt)
                        .commentIdentity(generateCommentIdentity(authorIdentity, postIdentity, createdAt, content))
                        .build())
                .postIdentity(postIdentity)
                .content(content)
                .build();
    }

    private String generateCommentIdentity(String authorIdentity, String postIdentity,
                                           LocalDateTime createdAt, String content) {
        try {
            StringBuilder valueToHash = new StringBuilder();

            valueToHash.append(authorIdentity);
            valueToHash.append("|post=").append(postIdentity);

            if (content != null && !content.isBlank()) {
                valueToHash.append("|content=").append(content);
            }

            valueToHash.append("|createdAt=").append(createdAt);

            MessageDigest digest = MessageDigest.getInstance("SHA-512");
            byte[] hash = digest.digest(valueToHash.toString().getBytes(StandardCharsets.UTF_8));

            return HexFormat.of().formatHex(hash);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("Unable to generate comment identity", e);
        }
    }
}
