package com.joinin.post.mapper;

import com.joinin.post.model.CommentByAuthorEntity;
import com.joinin.post.model.CommentByAuthorKey;
import com.joinin.post.model.CommentByPostEntity;
import com.joinin.post.model.CommentByPostPrimaryKey;
import org.springframework.stereotype.Service;

@Service
public class CommentByPostMapper {

    public CommentByPostEntity toCommentByPostEntity(CommentByAuthorEntity commentByAuthor) {
        CommentByAuthorKey authorKey = commentByAuthor.getKey();

        return CommentByPostEntity.builder()
                .primaryKey(CommentByPostPrimaryKey.builder()
                        .postIdentity(commentByAuthor.getPostIdentity())
                        .createdAt(authorKey.getCreatedAt())
                        .commentIdentity(authorKey.getCommentIdentity())
                        .build())
                .authorIdentity(authorKey.getAuthorIdentity())
                .content(commentByAuthor.getContent())
                .build();
    }
}
