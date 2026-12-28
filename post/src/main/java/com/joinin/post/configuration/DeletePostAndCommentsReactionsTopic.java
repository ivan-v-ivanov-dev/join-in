package com.joinin.post.configuration;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class DeletePostAndCommentsReactionsTopic {

    @Value("${spring.kafka.topic.delete-post-and-comment-reactions}")
    private String deletePostAndCommentReactionsTopic;
    @Value("${spring.kafka.partitions}")
    private int partitions;
    @Value("${spring.kafka.replicas}")
    private int replicas;

    @Bean
    NewTopic deletePostAndCommentReactions() {
        return TopicBuilder
                .name(deletePostAndCommentReactionsTopic)
                .partitions(partitions)
                .replicas(replicas)
                .build();
    }
}
