package com.joinin.post.model;

import lombok.*;
import org.springframework.data.cassandra.core.mapping.Column;
import org.springframework.data.cassandra.core.mapping.PrimaryKey;
import org.springframework.data.cassandra.core.mapping.Table;

@Getter
@Builder
@ToString
@NoArgsConstructor
@AllArgsConstructor
@Table("comments_by_post")
public class CommentByPostEntity {

    @PrimaryKey
    private CommentByPostPrimaryKey primaryKey;

    @Column("author_identity")
    private String authorIdentity;

    @Column("content")
    private String content;

}