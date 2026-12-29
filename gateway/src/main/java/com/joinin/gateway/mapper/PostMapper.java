package com.joinin.gateway.mapper;

import com.join_in.common_models.*;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface PostMapper {
    @Mapping(target = "image", source = "post.image")
    PostRpGatewayService fromPostRpPostServicetoPostRpGatewayService(PostRpPostService post);

    PollOptionRpGatewayService fromPollOptionRpPostServicetoPollOptionRpGatewayService(PollOptionRpPostService pollOption);

    CommentRpGatewayService fromCommentRpPostServicetoCommentRpGatewayService(CommentRpPostService comment);

    EditPostRpGatewayService fromEditPostRpPostServicetoEditPostRpGatewayService(EditPostRpPostService editPostRpPostService);

    EditPollOptionRpGatewayService fromEditPollOptionRpPostServicetoEditPollOptionRpGatewayService(EditPollOptionRpPostService pollOption);
}
