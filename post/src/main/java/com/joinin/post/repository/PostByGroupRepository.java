package com.joinin.post.repository;

import com.joinin.post.model.PostByGroupEntity;
import com.joinin.post.model.PostByGroupKey;
import org.springframework.data.cassandra.repository.CassandraRepository;
import org.springframework.data.cassandra.repository.CountQuery;
import org.springframework.data.cassandra.repository.Query;

import java.time.LocalDateTime;
import java.util.List;

public interface PostByGroupRepository extends CassandraRepository<PostByGroupEntity, PostByGroupKey> {

    @Query("""
            SELECT *
            FROM posts_by_group
            WHERE group_identity = ?0
            """)
    List<PostByGroupEntity> findAllByGroupIdentity(String groupIdentity);

    @CountQuery("""
            SELECT COUNT(*)
            FROM posts_by_group
            WHERE group_identity = ?0
            """)
    int countAllPostsByGroupIdentity(String groupIdentity);

    @Query("DELETE FROM posts_by_group WHERE group_identity = ?0 AND created_at = ?1 AND post_identity = ?2")
    void deletePost(String groupIdentity, LocalDateTime createdAt, String postIdentity);
}
