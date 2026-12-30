package com.joinin.post.service;

import com.join_in.common_models.*;
import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.DeletePostAndCommentReactions;
import com.join_in.kafka_models.messages.Notification;
import com.join_in.kafka_models.messages.PostImage;
import com.join_in.kafka_models.messages.UpdatePostImage;
import com.joinin.post.mapper.*;
import com.joinin.post.model.*;
import com.joinin.post.repository.*;
import com.joinin.post.service.contract.PostService;
import com.joinin.post.service.feign.MediaServiceClient;
import com.joinin.post.service.feign.ProfileServiceClient;
import com.joinin.post.service.feign.ReactionServiceClient;
import com.joinin.post.service.feign.RelationshipServiceClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Slf4j
@Service
@RequiredArgsConstructor
public class PostServiceImpl implements PostService {

    private final PostByAuthorRepository postByAuthorRepository;
    private final CommentByPostRepository commentByPostRepository;
    private final CommentByAuthorRepository commentByAuthorRepository;
    private final FeedUserRepository feedUserRepository;
    private final PostByIdRepository postByIdRepository;
    private final PostByGroupRepository postByGroupRepository;
    private final MediaServiceClient mediaServiceClient;
    private final ProfileServiceClient profileServiceClient;
    private final ReactionServiceClient reactionServiceClient;
    private final RelationshipServiceClient relationshipServiceClient;
    private final PostResponseMapper postResponseMapper;
    private final CommentResponseMapper commentResponseMapper;
    private final PostByIdMapper postByIdMapper;
    private final PostByAuthorMapper postByAuthorMapper;
    private final PostByGroupMapper postByGroupMapper;
    private final FeedUserMapper feedUserMapper;
    private final CommentByAuthorMapper commentByAuthorMapper;
    private final CommentByPostMapper commentByPostMapper;
    private final ImageIdentityCalculator imageIdentityCalculator;
    private final KafkaTemplate<String, KafkaMessage> kafkaTemplate;

    @Value("${spring.kafka.topic.post-an-image}")
    private String postAnImageTopic;
    @Value("${spring.kafka.topic.post-a-comment-notification}")
    private String postACommentNotificationTopic;
    @Value("${spring.kafka.topic.delete-post-and-comment-reactions}")
    private String deletePostAndCommentReactionsTopic;
    @Value("${spring.kafka.topic.update-post-image}")
    private String updatePostImageTopic;

    @Override
    public List<PostRpPostService> retrievePostsByAuthor(String identity) {
        List<PostByAuthorEntity> postEntities = postByAuthorRepository.findAllByAuthorIdentity(identity);
        log.info("Retrieve posts by author identity: " + identity);
        List<ProfileImageRpMediaService> profileImages = mediaServiceClient.retrieveProfileImagesForProfiles(List.of(identity));
        List<ProfileRpProfileNamesProfileService> profileNames = profileServiceClient.retrieveProfilesNames(List.of(identity));
        List<String> postsIdentities = postEntities.stream().map(e -> e.getKey().getPostIdentity()).toList();
        List<PostReactionsCountRpReactionService> postReactionsCount = reactionServiceClient.retrievePostReactionsCount(postsIdentities);

        List<PostRpPostService> posts = postEntities.stream()
                .map(postEntity -> {
                    String postIdentity = postEntity.getKey().getPostIdentity();
                    String postImage = null;
                    if (postEntity.isHasImage()) {
                        postImage = mediaServiceClient.retrievePostImage(postIdentity);
                    }
                    List<CommentByPostEntity> commentEntities = commentByPostRepository.findByPostIdentity(postIdentity);
                    List<String> commentAuthorIdentities = commentEntities.stream().map(CommentByPostEntity::getAuthorIdentity).toList();
                    List<ProfileImageRpMediaService> profileImagesRpMediaServices = mediaServiceClient.retrieveProfileImagesForProfiles(commentAuthorIdentities);
                    List<ProfileRpProfileNamesProfileService> commentProfileNames = profileServiceClient.retrieveProfilesNames(commentAuthorIdentities);
                    List<String> commentIdentities = commentEntities.stream().map(e -> e.getPrimaryKey().getCommentIdentity()).toList();
                    List<CommentReactionsCountRpReactionService> commentReactionsCount = reactionServiceClient.retrieveCommentsReactionsCount(commentIdentities);
                    List<CommentRpPostService> commentRpPostServices = commentEntities
                            .stream()
                            .map(e -> commentResponseMapper.fromCommentEntitytoCommentRpPostService(e, profileImagesRpMediaServices, commentProfileNames, commentReactionsCount))
                            .toList();
                    return postResponseMapper.fromPostByAuthortoPostRpPostService(postEntity, postImage, commentRpPostServices, profileImages, profileNames, postReactionsCount);
                })
                .toList();
        log.info("Retrieve comments for all posts");
        return posts;
    }

    @Override
    public List<PostRpPostService> retrieveProfileFeedPosts(String identity) {
        List<FeedUserEntity> feedPosts = feedUserRepository.findFeedByUserIdentity(identity);
        log.info("Retrieve user's feed posts by profile identity: " + identity);
        List<String> authorIdentities = feedPosts.stream().map(FeedUserEntity::getAuthorIdentity).toList();
        List<ProfileImageRpMediaService> profileImages = mediaServiceClient.retrieveProfileImagesForProfiles(authorIdentities);
        List<ProfileRpProfileNamesProfileService> profileNames = profileServiceClient.retrieveProfilesNames(authorIdentities);
        List<String> postIdentities = feedPosts.stream().map(e -> e.getPrimaryKey().getPostIdentity()).toList();
        List<PostReactionsCountRpReactionService> postReactionsCount = reactionServiceClient.retrievePostReactionsCount(postIdentities);

        List<PostRpPostService> posts = feedPosts
                .stream()
                .map(postEntity -> {
                    String postIdentity = postEntity.getPrimaryKey().getPostIdentity();
                    String postImage = null;
                    if (postEntity.getHasImage()) {
                        postImage = mediaServiceClient.retrievePostImage(postIdentity);
                    }

                    List<CommentByPostEntity> commentEntities = commentByPostRepository.findByPostIdentity(postIdentity);
                    List<String> commentAuthorIdentities = commentEntities.stream().map(CommentByPostEntity::getAuthorIdentity).toList();
                    List<ProfileImageRpMediaService> profileImagesRpMediaServices = mediaServiceClient.retrieveProfileImagesForProfiles(commentAuthorIdentities);
                    List<ProfileRpProfileNamesProfileService> commentProfileNames = profileServiceClient.retrieveProfilesNames(commentAuthorIdentities);
                    List<String> commentIdentities = commentEntities.stream().map(e -> e.getPrimaryKey().getCommentIdentity()).toList();
                    List<CommentReactionsCountRpReactionService> commentReactionsCount = reactionServiceClient.retrieveCommentsReactionsCount(commentIdentities);
                    List<CommentRpPostService> commentRpPostServices = commentEntities
                            .stream()
                            .map(e -> commentResponseMapper.fromCommentEntitytoCommentRpPostService(e, profileImagesRpMediaServices, commentProfileNames, commentReactionsCount))
                            .toList();
                    return postResponseMapper.fromFeedUserEntityToPostRpPostService(postEntity, postImage, commentRpPostServices, profileImages, profileNames, postReactionsCount);
                })
                .toList();
        log.info("Retrieve comments for all posts");
        return posts;
    }

    @Override
    public int retrieveProfilePostsCount(String identity) {
        int postsCount = postByAuthorRepository.retrieveProfilePostsCount(identity);
        log.info("Retrieve post count for profile: " + identity);
        return postsCount;
    }

    @Override
    public List<String> retrievePostIdentitiesByAuthor(String identity) {
        List<PostByAuthorEntity> postsByAuthor = postByAuthorRepository.findAllByAuthorIdentity(identity);
        log.info("Retrieve all post identities for profile: " + identity);
        return postsByAuthor
                .stream()
                .map(e -> e.getKey().getPostIdentity())
                .toList();
    }

    @Override
    public void postAPost(String profileIdentity, String groupIdentity, String content, byte[] imageBytes, String youtubeUrl, String pollQuestion, List<String> pollOptions) {
        // create posts_by_identity
        PostByIdEntity postByIdEntity = postByIdMapper.toEntity(profileIdentity, groupIdentity, content,
                imageBytes, youtubeUrl, pollQuestion, pollOptions);
        postByIdRepository.save(postByIdEntity);
        log.info("Post saved in posts_by_identity table. Post identity: " + postByIdEntity.getPostIdentity());

        // if has Image send to media service
        if (imageBytes != null && imageBytes.length != 0) {
            KafkaMessage postImageMessage = new PostImage(postByIdEntity.getPostIdentity(), postByIdEntity.getImageIdentity(), imageBytes);
            kafkaTemplate.send(postAnImageTopic, postImageMessage);
            log.info("Image sent to Media service. Image identity: " + postByIdEntity.getImageIdentity());
        }

        // create posts_by_author
        if (groupIdentity == null || groupIdentity.trim().isEmpty()) {
            PostByAuthorEntity postByAuthorEntity = postByAuthorMapper.toEntity(postByIdEntity);
            postByAuthorRepository.save(postByAuthorEntity);
            log.info("Post saved in posts_by_author table. Post identity: " + postByIdEntity.getPostIdentity());
        }

        // create posts_by_group
        if (groupIdentity != null && !groupIdentity.trim().isEmpty()) {
            PostByGroupEntity postByGroupEntity = postByGroupMapper.toEntity(postByIdEntity);
            postByGroupRepository.save(postByGroupEntity);
            log.info("Post saved in posts_by_group table. Post identity: " + postByIdEntity.getPostIdentity());
        }

        // create feed_by_user (extract all friends for this table)
        List<String> friendsIdentities = relationshipServiceClient.retrieveFriendsIdentities(postByIdEntity.getAuthorIdentity());
        if (!friendsIdentities.isEmpty()) {
            List<FeedUserEntity> feedByUserPosts = friendsIdentities.stream()
                    .map(userIdentity -> feedUserMapper.toEntity(postByIdEntity, userIdentity))
                    .toList();
            feedUserRepository.saveAll(feedByUserPosts);
            log.info("Posts saved in feed_by_user table. Post identity: " + postByIdEntity.getPostIdentity());
        }
    }

    @Override
    public void postAComment(String profileIdentity, String postIdentity, String content,
                             String postAuthorIdentity, String commentAuthorFirstName, String commentAuthorLastName) {
        // create comment by author entity
        CommentByAuthorEntity commentByAuthorEntity = commentByAuthorMapper.toCommentByAuthorEntity(profileIdentity, postIdentity, content);
        commentByAuthorRepository.save(commentByAuthorEntity);
        log.info("Comment saved in comments_by_author. Comment identity: " + commentByAuthorEntity.getKey().getCommentIdentity());

        // create comment by post entity
        CommentByPostEntity commentByPostEntity = commentByPostMapper.toCommentByPostEntity(commentByAuthorEntity);
        commentByPostRepository.save(commentByPostEntity);
        log.info("Comment saved in comments_by_post. Comment identity: " + commentByPostEntity.getPrimaryKey().getCommentIdentity());

        //send notification
        if (!profileIdentity.equals(postAuthorIdentity)) {
            KafkaMessage commentAPostNotification = new Notification(profileIdentity, postAuthorIdentity, postIdentity,
                    String.format("%s %s comment your publication", commentAuthorFirstName, commentAuthorLastName));
            kafkaTemplate.send(postACommentNotificationTopic, commentAPostNotification);
            log.info("Send post a comment notification");
        }
    }

    @Override
    public int retrieveGroupPostsCount(String identity) {
        int groupPostsCount = postByGroupRepository.countAllPostsByGroupIdentity(identity);
        log.info("Retrieve group posts count. Group identity: " + identity);
        return groupPostsCount;
    }

    @Override
    public List<PostRpPostService> retrieveGroupsPostsByGroupIdentity(String identity) {
        List<PostByGroupEntity> groupPosts = postByGroupRepository.findAllByGroupIdentity(identity);
        log.info("Retrieve posts by group identity: " + identity);

        List<String> profileIdentities = groupPosts.stream().map(PostByGroupEntity::getAuthorIdentity).toList();
        List<ProfileImageRpMediaService> profileImages = mediaServiceClient.retrieveProfileImagesForProfiles(profileIdentities);
        List<ProfileRpProfileNamesProfileService> profileNames = profileServiceClient.retrieveProfilesNames(profileIdentities);
        List<String> postsIdentities = groupPosts.stream().map(e -> e.getKey().getPostIdentity()).toList();
        List<PostReactionsCountRpReactionService> postReactionsCount = reactionServiceClient.retrievePostReactionsCount(postsIdentities);

        List<PostRpPostService> posts = groupPosts.stream()
                .map(postEntity -> {
                    String postIdentity = postEntity.getKey().getPostIdentity();
                    String postImage = null;
                    if (postEntity.isHasImage()) {
                        postImage = mediaServiceClient.retrievePostImage(postIdentity);
                    }
                    List<CommentByPostEntity> commentEntities = commentByPostRepository.findByPostIdentity(postIdentity);
                    List<String> commentAuthorIdentities = commentEntities.stream().map(CommentByPostEntity::getAuthorIdentity).toList();
                    List<ProfileImageRpMediaService> profileImagesRpMediaServices = mediaServiceClient.retrieveProfileImagesForProfiles(commentAuthorIdentities);
                    List<ProfileRpProfileNamesProfileService> commentProfileNames = profileServiceClient.retrieveProfilesNames(commentAuthorIdentities);
                    List<String> commentIdentities = commentEntities.stream().map(e -> e.getPrimaryKey().getCommentIdentity()).toList();
                    List<CommentReactionsCountRpReactionService> commentReactionsCount = reactionServiceClient.retrieveCommentsReactionsCount(commentIdentities);
                    List<CommentRpPostService> commentRpPostServices = commentEntities
                            .stream()
                            .map(e -> commentResponseMapper.fromCommentEntitytoCommentRpPostService(e, profileImagesRpMediaServices, commentProfileNames, commentReactionsCount))
                            .toList();
                    return postResponseMapper.fromPostByGroupEntityToPostRpPostService(postEntity, postImage, commentRpPostServices, profileImages, profileNames, postReactionsCount);
                })
                .toList();
        log.info("Retrieve comments for all posts");

        return posts;
    }

    @Override
    public void deleteAPost(String profileIdentity, String postIdentity) {
        Optional<PostByIdEntity> postOptional = postByIdRepository.findById(postIdentity);

        if (postOptional.isEmpty()) {
            log.warn("No post with that id: Post identity: " + postIdentity);
            return;
        }

        PostByIdEntity post = postOptional.get();

        List<CommentByPostEntity> comments = commentByPostRepository.findAllByPostIdentity(postIdentity);
        List<String> commentIdentities = comments.stream()
                .map(comment -> comment.getPrimaryKey().getCommentIdentity())
                .toList();
        KafkaMessage deletePostAndCommentsReactionsMessage =
                new DeletePostAndCommentReactions(postIdentity, commentIdentities.isEmpty() ? new ArrayList<>() : commentIdentities);
        kafkaTemplate.send(deletePostAndCommentReactionsTopic, deletePostAndCommentsReactionsMessage);
        log.info("Delete post and comments reactions message sent to Reaction service: Post identity: " + postIdentity);

        //delete comments
        comments.forEach(comment -> commentByAuthorRepository.deleteComment(
                comment.getAuthorIdentity(),
                comment.getPrimaryKey().getCreatedAt(),
                comment.getPrimaryKey().getCommentIdentity()));

        commentByPostRepository.deleteAllByPostIdentity(postIdentity);
        log.info("Comments for post deleted. Post identity: " + postIdentity);

        // delete post copies
        String postIdentityToBeDeleted = post.getPostIdentity();
        LocalDateTime createdAt = post.getCreatedAt();

        feedUserRepository.deleteAll(feedUserRepository.findAllByPostIdentity(postIdentityToBeDeleted));

        if (StringUtils.hasText(post.getGroupIdentity())) {
            postByGroupRepository.deletePost(post.getGroupIdentity(), createdAt, postIdentityToBeDeleted);
        }

        postByAuthorRepository.deletePost(post.getAuthorIdentity(), createdAt, postIdentityToBeDeleted);

        postByIdRepository.deleteById(postIdentityToBeDeleted);
        log.info("Post deleted. Post identity: " + postIdentityToBeDeleted);
    }

    @Override
    public EditPostRpPostService retrieveAPostByPostIdentity(String identity) {
        PostByIdEntity post = postByIdRepository.findByPostIdentity(identity).get();
        String postImage = null;
        if (post.isHasImage()) {
            postImage = mediaServiceClient.retrievePostImage(post.getPostIdentity());
        }
        log.info("Retrieve a post by post identity. Post identity: " + post.getPostIdentity());
        return postByIdMapper.fromPostByIdEntitytoEditPostRpPostService(post, postImage);
    }

    @Override
    public void editAPost(String postIdentity, String authorIdentity, String groupIdentity, String content,
                          byte[] image, String youtubeUrl, String pollQuestion, List<String> pollOptions) {
        Optional<PostByIdEntity> postByIdEntity = postByIdRepository.findByPostIdentity(postIdentity);
        if (postByIdEntity.isEmpty()) {
            log.info("No post found with this id. Post identity: " + postIdentity);
        }

        PostByIdEntity toRedact = postByIdEntity.get();

        toRedact.setHasText(toRedact.getContent() != null && !toRedact.getContent().trim().isEmpty());
        if (toRedact.isHasText()) {
            toRedact.setContent(content);
        }

        toRedact.setHasImage(image != null && image.length != 0);
        // set image identity
        if (toRedact.isHasImage()) {
            String oldImageIdentity = toRedact.getImageIdentity();
            toRedact.setImageIdentity(imageIdentityCalculator.generateImageIdentity(image));
            //Send old image identity and the new one via kafka to Media service
            KafkaMessage updatePostImageMessage = new UpdatePostImage(toRedact.getPostIdentity(), oldImageIdentity,
                    toRedact.getImageIdentity(), image);
            kafkaTemplate.send(updatePostImageTopic, updatePostImageMessage);
            log.info("New post image sent to Media service. Post identity: " + toRedact.getPostIdentity());
        }

        toRedact.setHasVideo(youtubeUrl != null && !youtubeUrl.trim().isEmpty());
        if (toRedact.isHasVideo()) {
            toRedact.setYoutubeUrl(youtubeUrl);
        }

        toRedact.setPoll(pollQuestion != null && !pollQuestion.trim().isEmpty());
        if (toRedact.isPoll()) {
            toRedact.setPollQuestion(pollQuestion);
            toRedact.setPollOptions(postByIdMapper.mapPollOptions(pollOptions));
        }

        // update posts_by_identity
        postByIdRepository.save(toRedact);

        // update posts_by_author
        if (groupIdentity == null || groupIdentity.trim().isEmpty()) {
            PostByAuthorEntity postByAuthorEntity = postByAuthorMapper.toEntity(toRedact);
            postByAuthorRepository.save(postByAuthorEntity);
            log.info("Post updated in posts_by_author table. Post identity: " + postByAuthorEntity.getKey().getPostIdentity());
        }

        // update posts_by_group
        if (groupIdentity != null && !groupIdentity.trim().isEmpty()) {
            PostByGroupEntity postByGroupEntity = postByGroupMapper.toEntity(toRedact);
            postByGroupRepository.save(postByGroupEntity);
            log.info("Post updated in posts_by_group table. Post identity: " + postByGroupEntity.getKey().getPostIdentity());
        }

        log.info("*** " + toRedact);

        // update feed_by_user table
        List<FeedUserEntity> feedPosts = feedUserRepository.findAllByPostIdentity(toRedact.getPostIdentity());

        feedPosts.forEach(feedPost -> {
            feedPost.setHasText(toRedact.isHasText());
            feedPost.setContent(toRedact.getContent());
            feedPost.setHasImage(toRedact.isHasImage());
            feedPost.setImageIdentity(toRedact.getImageIdentity());
            feedPost.setHasVideo(toRedact.isHasVideo());
            feedPost.setYoutubeUrl(toRedact.getYoutubeUrl());
            feedPost.setPollQuestion(toRedact.getPollQuestion());
            feedPost.setPollOptions(toRedact.getPollOptions());
        });

        feedUserRepository.saveAll(feedPosts);
        log.info("Posts updated in feed_by_user table. Post identity: " + toRedact.getPostIdentity());
    }
}
