package com.joinin.reaction.service.contract;

import com.join_in.common_models.CommentReactionsCountRpReactionService;

import java.util.List;

public interface CommentService {
    List<CommentReactionsCountRpReactionService> retrieveCommentsReactionsCount(List<String> identities);

    int retrieveCommentsReactionsCountByProfileIdentity(String identity);

    void likeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                      String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName);

    void dislikeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                         String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName);

    void deleteCommentReactions(List<String> commentIdentities);
}
