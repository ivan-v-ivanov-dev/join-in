package com.joinin.mvc.service;

import com.joinin.mvc.service.contract.ReactionService;
import com.joinin.mvc.service.feign.GatewayClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

@Slf4j
@Service
@RequiredArgsConstructor
public class ReactionServiceImpl implements ReactionService {

    private final GatewayClient gatewayClient;

    @Override
    public int retrieveReactionsCount(String identity) {
        int reactionsCount = gatewayClient.retrievePostsAndCommentsReactionsCount(identity);
        log.info("Retrieve total reactions count for profile: " + identity);
        return reactionsCount;
    }

    @Override
    public void likeAPost(String profileIdentity, String postIdentity) {
        gatewayClient.likeAPost(profileIdentity, postIdentity);
        log.info("User liked a post sent to Gateway service. Profile identity " + profileIdentity);
    }

    @Override
    public void dislikeAPost(String profileIdentity, String postIdentity) {
        gatewayClient.dislikeAPost(profileIdentity, postIdentity);
        log.info("User disliked a post sent to Gateway service. Profile identity " + profileIdentity);
    }

    @Override
    public void hahaAPost(String profileIdentity, String postIdentity) {
        gatewayClient.hahaAPost(profileIdentity, postIdentity);
        log.info("User haha a post sent to Gateway service. Profile identity " + profileIdentity);
    }

    @Override
    public void angryAPost(String profileIdentity, String postIdentity) {
        gatewayClient.angryAPost(profileIdentity, postIdentity);
        log.info("User angry a post sent to Gateway service. Profile identity " + profileIdentity);
    }

    @Override
    public void likeComment(String profileIdentity, String commentIdentity) {
        gatewayClient.likeAComment(profileIdentity, commentIdentity);
        log.info("User liked a comment sent to Gateway service. Profile identity " + profileIdentity);
    }

    @Override
    public void dislikeComment(String profileIdentity, String commentIdentity) {
        gatewayClient.dislikeAComment(profileIdentity, commentIdentity);
        log.info("User disliked a comment sent to Gateway service. Profile identity " + profileIdentity);
    }
}
