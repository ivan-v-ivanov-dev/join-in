package com.joinin.reaction.service.contract;

import com.join_in.common_models.PostReactionsCountRpReactionService;

import java.util.List;

public interface PostService {
    List<PostReactionsCountRpReactionService> retrievePostReactionsCount(List<String> identities);

    int retrievePostsReactionsCountByProfileIdentity(String identity);

    void likeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                   String reactionAuthorFirstName, String reactionAuthorLastName);

    void dislikeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                      String reactionAuthorFirstName, String reactionAuthorLastName);

    void hahaAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                   String reactionAuthorFirstName, String reactionAuthorLastName);

    void angryAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                    String reactionAuthorFirstName, String reactionAuthorLastName);

    void deletePostReactions(String postIdentity);
}
