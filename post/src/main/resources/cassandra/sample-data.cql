USE post_service;

-- =====================================================
-- POST 1: Text-only post
-- =====================================================

INSERT INTO posts_by_identity (post_identity,
                               author_identity,
                               content,
                               has_text,
                               has_image,
                               has_video,
                               is_poll,
                               created_at)
VALUES ('5ae54cd25ee6f174be6eb2f14c9c38c475f7da941ed698fca2f338db34f878c5e51ec9f10228b037885c9ee058c93c6276df02b6aa6fbc53f60d53323117f3dd',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Hello everyone! I am currently working on a new social network built with Java, Spring Boot and Cassandra.',
        true,
        false,
        false,
        false,
        '2026-07-28T10:00:00.000Z');

INSERT INTO posts_by_author (author_identity,
                             created_at,
                             post_identity,
                             content,
                             has_text,
                             has_image,
                             has_video,
                             is_poll)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:00:00.000Z',
        '5ae54cd25ee6f174be6eb2f14c9c38c475f7da941ed698fca2f338db34f878c5e51ec9f10228b037885c9ee058c93c6276df02b6aa6fbc53f60d53323117f3dd',
        'Hello everyone! I am currently working on a new social network built with Java, Spring Boot and Cassandra.',
        true,
        false,
        false,
        false);


INSERT INTO feed_by_user (user_identity,
                          created_at,
                          post_identity,
                          author_identity,
                          content,
                          has_text,
                          has_image,
                          has_video,
                          is_poll)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:00:00.000Z',
        '5ae54cd25ee6f174be6eb2f14c9c38c475f7da941ed698fca2f338db34f878c5e51ec9f10228b037885c9ee058c93c6276df02b6aa6fbc53f60d53323117f3dd',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Hello everyone! I am currently working on a new social network built with Java, Spring Boot and Cassandra.',
        true,
        false,
        false,
        false);


-- =====================================================
-- POST 2: Text and image
-- =====================================================

INSERT INTO posts_by_identity (post_identity,
                               author_identity,
                               content,
                               has_text,
                               has_image,
                               has_video,
                               is_poll,
                               image_identity,
                               created_at)
VALUES ('afe70797e1b617f524fbbec74d4f8ce4d292cef7ecd500965bf2278591d18c1096a7647f578f0cbafa5d080ef0ba30d4939ed4901c103b08fd326a22cafd0b72',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Here is a preview of the new feed page of my social network.',
        true,
        true,
        false,
        false,
        'image-feed-preview-002',
        '2026-07-28T10:05:00.000Z');

INSERT INTO posts_by_author (author_identity,
                             created_at,
                             post_identity,
                             content,
                             has_text,
                             has_image,
                             has_video,
                             is_poll,
                             image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:05:00.000Z',
        'afe70797e1b617f524fbbec74d4f8ce4d292cef7ecd500965bf2278591d18c1096a7647f578f0cbafa5d080ef0ba30d4939ed4901c103b08fd326a22cafd0b72',
        'Here is a preview of the new feed page of my social network.',
        true,
        true,
        false,
        false,
        'image-feed-preview-002');


INSERT INTO feed_by_user (user_identity,
                          created_at,
                          post_identity,
                          author_identity,
                          content,
                          has_text,
                          has_image,
                          has_video,
                          is_poll,
                          image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:05:00.000Z',
        'afe70797e1b617f524fbbec74d4f8ce4d292cef7ecd500965bf2278591d18c1096a7647f578f0cbafa5d080ef0ba30d4939ed4901c103b08fd326a22cafd0b72',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Here is a preview of the new feed page of my social network.',
        true,
        true,
        false,
        false,
        'image-feed-preview-002');


-- =====================================================
-- POST 3: Text and YouTube video
-- =====================================================

INSERT INTO posts_by_identity (post_identity,
                               author_identity,
                               content,
                               has_text,
                               has_image,
                               has_video,
                               is_poll,
                               youtube_url,
                               created_at)
VALUES ('6c9c4561bb7c0a19fb372907575ab8868ce68b5b46a7a837323fa80a1b76ea422d6e3e2ae04eb5eac8274f9fac62024e79e1834a1611f29a6a207b9953226507',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'This video provides a useful introduction to Java programming.',
        true,
        false,
        true,
        false,
        'https://www.youtube.com/watch?v=grEKMHGYyns',
        '2026-07-28T10:10:00.000Z');

INSERT INTO posts_by_author (author_identity,
                             created_at,
                             post_identity,
                             content,
                             has_text,
                             has_image,
                             has_video,
                             is_poll,
                             youtube_url)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:10:00.000Z',
        '6c9c4561bb7c0a19fb372907575ab8868ce68b5b46a7a837323fa80a1b76ea422d6e3e2ae04eb5eac8274f9fac62024e79e1834a1611f29a6a207b9953226507',
        'This video provides a useful introduction to Java programming.',
        true,
        false,
        true,
        false,
        'https://www.youtube.com/watch?v=grEKMHGYyns');


INSERT INTO feed_by_user (user_identity,
                          created_at,
                          post_identity,
                          author_identity,
                          content,
                          has_text,
                          has_image,
                          has_video,
                          is_poll,
                          youtube_url)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:10:00.000Z',
        '6c9c4561bb7c0a19fb372907575ab8868ce68b5b46a7a837323fa80a1b76ea422d6e3e2ae04eb5eac8274f9fac62024e79e1834a1611f29a6a207b9953226507',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'This video provides a useful introduction to Java programming.',
        true,
        false,
        true,
        false,
        'https://www.youtube.com/watch?v=grEKMHGYyns');


-- =====================================================
-- POST 4: Image-only post
-- =====================================================

INSERT INTO posts_by_identity (post_identity,
                               author_identity,
                               has_text,
                               has_image,
                               has_video,
                               is_poll,
                               image_identity,
                               created_at)
VALUES ('2d9f88c586a48377495a3b9691ccc4d651ecf33ca55b735348d398e42f0304194ee08fbd72705b80cdab2b8ae8e24392ee2e4e5983a903225482f452ac592dbb',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        false,
        true,
        false,
        false,
        'image-workspace-004',
        '2026-07-28T10:15:00.000Z');

INSERT INTO posts_by_author (author_identity,
                             created_at,
                             post_identity,
                             has_text,
                             has_image,
                             has_video,
                             is_poll,
                             image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:15:00.000Z',
        '2d9f88c586a48377495a3b9691ccc4d651ecf33ca55b735348d398e42f0304194ee08fbd72705b80cdab2b8ae8e24392ee2e4e5983a903225482f452ac592dbb',
        false,
        true,
        false,
        false,
        'image-workspace-004');


INSERT INTO feed_by_user (user_identity,
                          created_at,
                          post_identity,
                          author_identity,
                          has_text,
                          has_image,
                          has_video,
                          is_poll,
                          image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:15:00.000Z',
        '2d9f88c586a48377495a3b9691ccc4d651ecf33ca55b735348d398e42f0304194ee08fbd72705b80cdab2b8ae8e24392ee2e4e5983a903225482f452ac592dbb',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        false,
        true,
        false,
        false,
        'image-workspace-004');


-- =====================================================
-- POST 5: Poll
-- =====================================================

INSERT INTO posts_by_identity (post_identity,
                               author_identity,
                               has_text,
                               has_image,
                               has_video,
                               is_poll,
                               poll_question,
                               poll_options,
                               created_at)
VALUES ('0319e23704162c7a8961bf0f2866724641559012007b0ee1ad724a49d532ada1851c2ebd9fd0c5637907a699b203ea28d09040aa7b5eab027a7b627ae6ba8fa9',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        false,
        false,
        false,
        true,
        'Which is your favourite programming language?',
        [
            {
                option_identity: 'poll-option-java',
                option_text: 'Java',
                vote_count: 12
                },
            {
                option_identity: 'poll-option-python',
                option_text: 'Python',
                vote_count: 9
                },
            {
                option_identity: 'poll-option-javascript',
                option_text: 'JavaScript',
                vote_count: 6
                },
            {
                option_identity: 'poll-option-csharp',
                option_text: 'C#',
                vote_count: 4
                }
            ],
        '2026-07-28T10:20:00.000Z');

INSERT INTO posts_by_author (author_identity,
                             created_at,
                             post_identity,
                             has_text,
                             has_image,
                             has_video,
                             is_poll,
                             poll_question,
                             poll_options)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:20:00.000Z',
        '0319e23704162c7a8961bf0f2866724641559012007b0ee1ad724a49d532ada1851c2ebd9fd0c5637907a699b203ea28d09040aa7b5eab027a7b627ae6ba8fa9',
        false,
        false,
        false,
        true,
        'Which is your favourite programming language?',
        [
            {
                option_identity: 'poll-option-java',
                option_text: 'Java',
                vote_count: 12
                },
            {
                option_identity: 'poll-option-python',
                option_text: 'Python',
                vote_count: 9
                },
            {
                option_identity: 'poll-option-javascript',
                option_text: 'JavaScript',
                vote_count: 6
                },
            {
                option_identity: 'poll-option-csharp',
                option_text: 'C#',
                vote_count: 4
                }
            ]);


INSERT INTO feed_by_user (user_identity,
                          created_at,
                          post_identity,
                          author_identity,
                          has_text,
                          has_image,
                          has_video,
                          is_poll,
                          poll_question,
                          poll_options)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '2026-07-28T10:20:00.000Z',
        '0319e23704162c7a8961bf0f2866724641559012007b0ee1ad724a49d532ada1851c2ebd9fd0c5637907a699b203ea28d09040aa7b5eab027a7b627ae6ba8fa9',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        false,
        false,
        false,
        true,
        'Which is your favourite programming language?',
        [
            {
                option_identity: 'poll-option-java',
                option_text: 'Java',
                vote_count: 12
                },
            {
                option_identity: 'poll-option-python',
                option_text: 'Python',
                vote_count: 9
                },
            {
                option_identity: 'poll-option-javascript',
                option_text: 'JavaScript',
                vote_count: 6
                },
            {
                option_identity: 'poll-option-csharp',
                option_text: 'C#',
                vote_count: 4
                }
            ]);


-- =====================================================
-- COMMENTS
-- One comment for each friend profile
-- comment_identity values are SHA-512 checksums
-- =====================================================

-- Petur | SHA-512("comment-petur-001")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('5ae54cd25ee6f174be6eb2f14c9c38c475f7da941ed698fca2f338db34f878c5e51ec9f10228b037885c9ee058c93c6276df02b6aa6fbc53f60d53323117f3dd',
        '2026-07-28T10:01:00.000Z',
        '745e7ba3e356a15eee31e7c42ca83e9eab296b6ad5a13c7afee4a3779a18c1c2ea5fa65b27638aabbc50f8bc71be59ae3243db17c66ea11f63555b7e61767cad',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'This sounds like an interesting project!');

-- Georgi | SHA-512("comment-georgi-002")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('5ae54cd25ee6f174be6eb2f14c9c38c475f7da941ed698fca2f338db34f878c5e51ec9f10228b037885c9ee058c93c6276df02b6aa6fbc53f60d53323117f3dd',
        '2026-07-28T10:02:00.000Z',
        '06f6aece1bcab67f763945239186fea8e0147ebc61c3fc0ed80b6ff30d911d3fd90bbfc96360f7267fa24725e208c154c15feeeae2e69f829cd411da07db932e',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'Java and Cassandra are a great combination for this type of application.');

-- Stoyan | SHA-512("comment-stoyan-003")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('afe70797e1b617f524fbbec74d4f8ce4d292cef7ecd500965bf2278591d18c1096a7647f578f0cbafa5d080ef0ba30d4939ed4901c103b08fd326a22cafd0b72',
        '2026-07-28T10:06:00.000Z',
        '8582e9cce74f9acc1f1806e9afcdc6b8af1e62ffeeefbd1b15d642b7ae971b2b7f3fde60d03e62d5f0c9b3f72e7b3628ac8d7226b67f1a083404e6aa25700d04',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'The feed page looks clean and easy to use.');

-- Victoriya | SHA-512("comment-victoriya-004")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('afe70797e1b617f524fbbec74d4f8ce4d292cef7ecd500965bf2278591d18c1096a7647f578f0cbafa5d080ef0ba30d4939ed4901c103b08fd326a22cafd0b72',
        '2026-07-28T10:07:00.000Z',
        '03c23500a20aac85c64be572c57c5d5a83b387fb0151f801c831011c2eb7ae7b03c630d95cdacc2e87958add57683626cf2db55787c16b508b3cc6d74fafcae3',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'I like the layout and the image preview.');

-- Mariya | SHA-512("comment-mariya-005")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('6c9c4561bb7c0a19fb372907575ab8868ce68b5b46a7a837323fa80a1b76ea422d6e3e2ae04eb5eac8274f9fac62024e79e1834a1611f29a6a207b9953226507',
        '2026-07-28T10:11:00.000Z',
        'ae64b2a9de13224d1b0ac0758d7b9b7cdb455deb72d8f162bd09947d220963786ef3e8b5a80c17fea1b34386ff93d4c7bc9f57e1a3a2e4be4a9623dab7792481',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Thanks for sharing this video.');

-- Konstantin | SHA-512("comment-konstantin-006")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('6c9c4561bb7c0a19fb372907575ab8868ce68b5b46a7a837323fa80a1b76ea422d6e3e2ae04eb5eac8274f9fac62024e79e1834a1611f29a6a207b9953226507',
        '2026-07-28T10:12:00.000Z',
        '9c4f65b0b6d677f4e586f7d43479bfe3b30822e00f9df3ff360e560b8103a95ef79ca972abb4a00db98abb7ef24ac7b8fed3992e70b590118e570c49e264573f',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'This is a useful introduction for Java beginners.');

-- Angel | SHA-512("comment-angel-007")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('2d9f88c586a48377495a3b9691ccc4d651ecf33ca55b735348d398e42f0304194ee08fbd72705b80cdab2b8ae8e24392ee2e4e5983a903225482f452ac592dbb',
        '2026-07-28T10:16:00.000Z',
        'f0b297e834095c0425aa0e41fda086e2c56eaff036a113f0ff02878bc76cfb5dd5a0b1b0189dda167e9beae1839f8e32c1909b7f994760fce44f3e6ca5ddd6be',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Great development setup!');

-- Iliya | SHA-512("comment-iliya-008")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('2d9f88c586a48377495a3b9691ccc4d651ecf33ca55b735348d398e42f0304194ee08fbd72705b80cdab2b8ae8e24392ee2e4e5983a903225482f452ac592dbb',
        '2026-07-28T10:17:00.000Z',
        '86be8ae0303bf1cb58a391e0cf28d8d297d1147ab7e52501024cc7d94907bbb3608e9d983ae42ab7ca18afbde4286b811a4e22d7129d0745281be6e44ae36c9c',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'The workspace looks very productive.');

-- Tanya | SHA-512("comment-tanya-009")
INSERT INTO comments_by_post (post_identity,
                              created_at,
                              comment_identity,
                              author_identity,
                              content)
VALUES ('0319e23704162c7a8961bf0f2866724641559012007b0ee1ad724a49d532ada1851c2ebd9fd0c5637907a699b203ea28d09040aa7b5eab027a7b627ae6ba8fa9',
        '2026-07-28T10:21:00.000Z',
        '40cb549c685e99214bdc012cbbbd4590019cb60639e9ffc3e0d2676ec4ef91eb47a195290b7f069a90199b81570676edd12554ac4084d77aae7e2f650ada36de',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Java is my favourite because of Spring Boot.');


-- =====================================================
-- COMMENTS BY AUTHOR
-- Duplicated from comments_by_post for queries by user
-- =====================================================

-- Petur
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
           '2026-07-28T10:01:00.000Z',
           '745e7ba3e356a15eee31e7c42ca83e9eab296b6ad5a13c7afee4a3779a18c1c2ea5fa65b27638aabbc50f8bc71be59ae3243db17c66ea11f63555b7e61767cad',
           '5ae54cd25ee6f174be6eb2f14c9c38c475f7da941ed698fca2f338db34f878c5e51ec9f10228b037885c9ee058c93c6276df02b6aa6fbc53f60d53323117f3dd',
           'This sounds like an interesting project!'
       );


-- Georgi
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
           '2026-07-28T10:02:00.000Z',
           '06f6aece1bcab67f763945239186fea8e0147ebc61c3fc0ed80b6ff30d911d3fd90bbfc96360f7267fa24725e208c154c15feeeae2e69f829cd411da07db932e',
           '5ae54cd25ee6f174be6eb2f14c9c38c475f7da941ed698fca2f338db34f878c5e51ec9f10228b037885c9ee058c93c6276df02b6aa6fbc53f60d53323117f3dd',
           'Java and Cassandra are a great combination for this type of application.'
       );


-- Stoyan
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
           '2026-07-28T10:06:00.000Z',
           '8582e9cce74f9acc1f1806e9afcdc6b8af1e62ffeeefbd1b15d642b7ae971b2b7f3fde60d03e62d5f0c9b3f72e7b3628ac8d7226b67f1a083404e6aa25700d04',
           'afe70797e1b617f524fbbec74d4f8ce4d292cef7ecd500965bf2278591d18c1096a7647f578f0cbafa5d080ef0ba30d4939ed4901c103b08fd326a22cafd0b72',
           'The feed page looks clean and easy to use.'
       );


-- Victoriya
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
           '2026-07-28T10:07:00.000Z',
           '03c23500a20aac85c64be572c57c5d5a83b387fb0151f801c831011c2eb7ae7b03c630d95cdacc2e87958add57683626cf2db55787c16b508b3cc6d74fafcae3',
           'afe70797e1b617f524fbbec74d4f8ce4d292cef7ecd500965bf2278591d18c1096a7647f578f0cbafa5d080ef0ba30d4939ed4901c103b08fd326a22cafd0b72',
           'I like the layout and the image preview.'
       );


-- Mariya
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
           '2026-07-28T10:11:00.000Z',
           'ae64b2a9de13224d1b0ac0758d7b9b7cdb455deb72d8f162bd09947d220963786ef3e8b5a80c17fea1b34386ff93d4c7bc9f57e1a3a2e4be4a9623dab7792481',
           '6c9c4561bb7c0a19fb372907575ab8868ce68b5b46a7a837323fa80a1b76ea422d6e3e2ae04eb5eac8274f9fac62024e79e1834a1611f29a6a207b9953226507',
           'Thanks for sharing this video.'
       );


-- Konstantin
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
           '2026-07-28T10:12:00.000Z',
           '9c4f65b0b6d677f4e586f7d43479bfe3b30822e00f9df3ff360e560b8103a95ef79ca972abb4a00db98abb7ef24ac7b8fed3992e70b590118e570c49e264573f',
           '6c9c4561bb7c0a19fb372907575ab8868ce68b5b46a7a837323fa80a1b76ea422d6e3e2ae04eb5eac8274f9fac62024e79e1834a1611f29a6a207b9953226507',
           'This is a useful introduction for Java beginners.'
       );


-- Angel
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
           '2026-07-28T10:16:00.000Z',
           'f0b297e834095c0425aa0e41fda086e2c56eaff036a113f0ff02878bc76cfb5dd5a0b1b0189dda167e9beae1839f8e32c1909b7f994760fce44f3e6ca5ddd6be',
           '2d9f88c586a48377495a3b9691ccc4d651ecf33ca55b735348d398e42f0304194ee08fbd72705b80cdab2b8ae8e24392ee2e4e5983a903225482f452ac592dbb',
           'Great development setup!'
       );


-- Iliya
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
           '2026-07-28T10:17:00.000Z',
           '86be8ae0303bf1cb58a391e0cf28d8d297d1147ab7e52501024cc7d94907bbb3608e9d983ae42ab7ca18afbde4286b811a4e22d7129d0745281be6e44ae36c9c',
           '2d9f88c586a48377495a3b9691ccc4d651ecf33ca55b735348d398e42f0304194ee08fbd72705b80cdab2b8ae8e24392ee2e4e5983a903225482f452ac592dbb',
           'The workspace looks very productive.'
       );


-- Tanya
INSERT INTO comments_by_author (
    author_identity,
    created_at,
    comment_identity,
    post_identity,
    content
)
VALUES (
           '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
           '2026-07-28T10:21:00.000Z',
           '40cb549c685e99214bdc012cbbbd4590019cb60639e9ffc3e0d2676ec4ef91eb47a195290b7f069a90199b81570676edd12554ac4084d77aae7e2f650ada36de',
           '0319e23704162c7a8961bf0f2866724641559012007b0ee1ad724a49d532ada1851c2ebd9fd0c5637907a699b203ea28d09040aa7b5eab027a7b627ae6ba8fa9',
           'Java is my favourite because of Spring Boot.'
       );


-- FEED Posts

-- =====================================================
-- POSTS FOR PETUR
-- =====================================================

-- Petur post 1: text
-- post_identity: 7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               created_at)
VALUES ('7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Started refactoring one of my backend services today. The code is already much easier to maintain.', true,
        false, false, false, '2026-07-29T09:00:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll)
VALUES ('9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91', '2026-07-29T09:00:00.000Z',
        '7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        'Started refactoring one of my backend services today. The code is already much easier to maintain.', true,
        false, false, false);

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:00:00.000Z',
        '7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Started refactoring one of my backend services today. The code is already much easier to maintain.', true,
        false, false, false);

-- Comment 1 on Petur post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        '2026-07-29T09:01:00.000Z',
        'e4978ad7b95dd9acfbebf3454d3fd115860f2fce22c26ef1a93a95edc0bd43fb4329e4d0428dd0a993fcb054e72b940bcfa684a606f0809e5308fb608bf0dbb6',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Nice update. I like how this is progressing.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:01:00.000Z',
        'e4978ad7b95dd9acfbebf3454d3fd115860f2fce22c26ef1a93a95edc0bd43fb4329e4d0428dd0a993fcb054e72b940bcfa684a606f0809e5308fb608bf0dbb6',
        '7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        'Nice update. I like how this is progressing.');

-- Comment 2 on Petur post 1 by Stoyan
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        '2026-07-29T09:02:00.000Z',
        '3dab9e9191c26f3923b5ef2a9fad15754fd2d395b092166a83be0c35403e2e55d009cbb02812fa346345524c599ac8c3fdbb0e98792f60ac0e725fc22e474565',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'This looks really good. Thanks for sharing it.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627', '2026-07-29T09:02:00.000Z',
        '3dab9e9191c26f3923b5ef2a9fad15754fd2d395b092166a83be0c35403e2e55d009cbb02812fa346345524c599ac8c3fdbb0e98792f60ac0e725fc22e474565',
        '7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        'This looks really good. Thanks for sharing it.');

-- Comment 3 on Petur post 1 by Konstantin
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        '2026-07-29T09:03:00.000Z',
        '9dcd4d50c689b3062756c816c5f4a601873d6f2ac0d64d1afdadcb586eba36790565070c8b53047861b92852e6f4c550daee29ea73d7e61c4987fc5091b7faa1',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'Interesting idea. I would like to see the next version.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', '2026-07-29T09:03:00.000Z',
        '9dcd4d50c689b3062756c816c5f4a601873d6f2ac0d64d1afdadcb586eba36790565070c8b53047861b92852e6f4c550daee29ea73d7e61c4987fc5091b7faa1',
        '7e72ef10d4780ea9f48cce75ccb788abed35372146cd60390519c057681e66000d9c4ed3d92c865047615cc13692a2149fa848cef318f4bada0220370ff97573',
        'Interesting idea. I would like to see the next version.');

-- Petur post 2: image + text
-- post_identity: a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f
-- image_identity (random SHA-512): 847727dc2ad05f4b0dce231fd3ce9208fbc8313fbc3692aa1b88abc08cbab02fd6e6b0bafca13c25e2289c399ad9fa06f71c1fa86dd11cf79cf24b9e1bb8e580

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               image_identity, created_at)
VALUES ('a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'A small preview of my development setup after reorganising the workspace.', true, true, false, false,
        '847727dc2ad05f4b0dce231fd3ce9208fbc8313fbc3692aa1b88abc08cbab02fd6e6b0bafca13c25e2289c399ad9fa06f71c1fa86dd11cf79cf24b9e1bb8e580',
        '2026-07-29T09:15:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, image_identity)
VALUES ('9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91', '2026-07-29T09:15:00.000Z',
        'a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        'A small preview of my development setup after reorganising the workspace.', true, true, false, false,
        '847727dc2ad05f4b0dce231fd3ce9208fbc8313fbc3692aa1b88abc08cbab02fd6e6b0bafca13c25e2289c399ad9fa06f71c1fa86dd11cf79cf24b9e1bb8e580');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:15:00.000Z',
        'a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'A small preview of my development setup after reorganising the workspace.', true, true, false, false,
        '847727dc2ad05f4b0dce231fd3ce9208fbc8313fbc3692aa1b88abc08cbab02fd6e6b0bafca13c25e2289c399ad9fa06f71c1fa86dd11cf79cf24b9e1bb8e580');

-- Comment 1 on Petur post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        '2026-07-29T09:16:00.000Z',
        'fcbb713b71de49d0be9aae64de47b92d5eeaa9c7367065d88ec6851bfaa8304ae1ee3219652ba8720b5c79a185172b9635bf5fb323d365f3bd7b5cd023c0b4ce',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Great work. The project is becoming more complete.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:16:00.000Z',
        'fcbb713b71de49d0be9aae64de47b92d5eeaa9c7367065d88ec6851bfaa8304ae1ee3219652ba8720b5c79a185172b9635bf5fb323d365f3bd7b5cd023c0b4ce',
        'a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        'Great work. The project is becoming more complete.');

-- Comment 2 on Petur post 2 by Victoriya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        '2026-07-29T09:17:00.000Z',
        '2e1301c218ccc8b6b03a630c271ff825f57c365398de8e69ecce39aad94b1bd5bfc8b3b39d35215f5433423b6bd74732e56aaf2ff6caad4d575937847ffa456f',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'This is a useful example and the result looks clean.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('d52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', '2026-07-29T09:17:00.000Z',
        '2e1301c218ccc8b6b03a630c271ff825f57c365398de8e69ecce39aad94b1bd5bfc8b3b39d35215f5433423b6bd74732e56aaf2ff6caad4d575937847ffa456f',
        'a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        'This is a useful example and the result looks clean.');

-- Comment 3 on Petur post 2 by Angel
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        '2026-07-29T09:18:00.000Z',
        '0580547e79437450dec689ece7c64956f848112854716ef809dc814edd896c0820193ff814a11e721a9cb9e1db9618bbd8e613db91f53d7c964e74cac93d074f',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Good progress. Keep us updated when you add more features.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71', '2026-07-29T09:18:00.000Z',
        '0580547e79437450dec689ece7c64956f848112854716ef809dc814edd896c0820193ff814a11e721a9cb9e1db9618bbd8e613db91f53d7c964e74cac93d074f',
        'a78b1677ee7bcb23ce0265c6954399817e95508e065a7c89980549c0fd2bc807d63598937cf4420f614929c540d0309738035c69babe146facdc4be31533770f',
        'Good progress. Keep us updated when you add more features.');


-- =====================================================
-- POSTS FOR GEORGI
-- =====================================================

-- Georgi post 1: image
-- post_identity: 89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e
-- image_identity (random SHA-512): 350e6eedc3a5cbd98103471411128969b311ac34ff6d267e60990ea8d1f5e9b10a5270609fbcd873ea8b675c97e257423866d561f2d8e7540730e1179f4dca88

INSERT INTO posts_by_identity (post_identity, author_identity, has_text, has_image, has_video, is_poll, image_identity,
                               created_at)
VALUES ('89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', false, true, false, false,
        '350e6eedc3a5cbd98103471411128969b311ac34ff6d267e60990ea8d1f5e9b10a5270609fbcd873ea8b675c97e257423866d561f2d8e7540730e1179f4dca88',
        '2026-07-29T09:30:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, has_text, has_image, has_video, is_poll,
                             image_identity)
VALUES ('771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', '2026-07-29T09:30:00.000Z',
        '89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        false, true, false, false,
        '350e6eedc3a5cbd98103471411128969b311ac34ff6d267e60990ea8d1f5e9b10a5270609fbcd873ea8b675c97e257423866d561f2d8e7540730e1179f4dca88');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, has_text, has_image, has_video,
                          is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:30:00.000Z',
        '89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', false, true, false, false,
        '350e6eedc3a5cbd98103471411128969b311ac34ff6d267e60990ea8d1f5e9b10a5270609fbcd873ea8b675c97e257423866d561f2d8e7540730e1179f4dca88');

-- Comment 1 on Georgi post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        '2026-07-29T09:31:00.000Z',
        'aeef004b52732cb81bd39d62cd18ec6028879373622291815442ddab956caf983e8701d154bfb001a69c7737973e81b96fc9b7dafc8a23afff0063fbb7aa23e9',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I like this approach. It should work well for the application.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:31:00.000Z',
        'aeef004b52732cb81bd39d62cd18ec6028879373622291815442ddab956caf983e8701d154bfb001a69c7737973e81b96fc9b7dafc8a23afff0063fbb7aa23e9',
        '89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        'I like this approach. It should work well for the application.');

-- Comment 2 on Georgi post 1 by Victoriya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        '2026-07-29T09:32:00.000Z',
        'd4a4dae60a60f9e99db255e7c7525dff383a457b1734aacfa96a6bce13d7e6e682e3d4d80de61f8534cffe47c8250cb856a01c7dd98a40f1a19672a65d4fdd6c',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Looks promising. The implementation seems very practical.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('d52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', '2026-07-29T09:32:00.000Z',
        'd4a4dae60a60f9e99db255e7c7525dff383a457b1734aacfa96a6bce13d7e6e682e3d4d80de61f8534cffe47c8250cb856a01c7dd98a40f1a19672a65d4fdd6c',
        '89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        'Looks promising. The implementation seems very practical.');

-- Comment 3 on Georgi post 1 by Angel
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        '2026-07-29T09:33:00.000Z',
        'a970bacfa27fc57fb2fa83059b82dbc82b7316173f041bde866a6de388ffdcbf933cd08938c51090ba9c3d0f2f0f0fc455127d26990a8b1b72aaab9bbd1c644c',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Nice work. The structure is easy to understand.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71', '2026-07-29T09:33:00.000Z',
        'a970bacfa27fc57fb2fa83059b82dbc82b7316173f041bde866a6de388ffdcbf933cd08938c51090ba9c3d0f2f0f0fc455127d26990a8b1b72aaab9bbd1c644c',
        '89ee76eafadbf490e1c72a472f7352bea4c8896dfe96b722fe9a42732cac80dd1b47f97539abb55d8103aaf8af54757f1b998df9a747ed2c844f4a840183b44e',
        'Nice work. The structure is easy to understand.');

-- Georgi post 2: video
-- post_identity: 6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               youtube_url, created_at)
VALUES ('6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I found this programming video useful, so I am sharing it with everyone.', true, false, true, false,
        'https://www.youtube.com/watch?v=vtPkZShrvXQ', '2026-07-29T09:45:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, youtube_url)
VALUES ('771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', '2026-07-29T09:45:00.000Z',
        '6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        'I found this programming video useful, so I am sharing it with everyone.', true, false, true, false,
        'https://www.youtube.com/watch?v=vtPkZShrvXQ');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, youtube_url)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:45:00.000Z',
        '6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I found this programming video useful, so I am sharing it with everyone.', true, false, true, false,
        'https://www.youtube.com/watch?v=vtPkZShrvXQ');

-- Comment 1 on Georgi post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        '2026-07-29T09:46:00.000Z',
        '047128c05508a3598216a45cba92185f3c1c441c28cd1ee9c741d37faa6ef55f02ed6e3dfb5cd2da27647ff1401469ca9452bccff5ff4fcd0bd4c53d33a8f32c',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Nice update. I like how this is progressing.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T09:46:00.000Z',
        '047128c05508a3598216a45cba92185f3c1c441c28cd1ee9c741d37faa6ef55f02ed6e3dfb5cd2da27647ff1401469ca9452bccff5ff4fcd0bd4c53d33a8f32c',
        '6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        'Nice update. I like how this is progressing.');

-- Comment 2 on Georgi post 2 by Mariya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        '2026-07-29T09:47:00.000Z',
        '713e7e63f779cf1f6924bbbf574cd5bb2c7295f409aa389bb2fc70bd248531fa27bb9315a58152c7ee746d6da871d2d221bc73a4aee52620b4b419ac6dfa8f15',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'This looks really good. Thanks for sharing it.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f', '2026-07-29T09:47:00.000Z',
        '713e7e63f779cf1f6924bbbf574cd5bb2c7295f409aa389bb2fc70bd248531fa27bb9315a58152c7ee746d6da871d2d221bc73a4aee52620b4b419ac6dfa8f15',
        '6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        'This looks really good. Thanks for sharing it.');

-- Comment 3 on Georgi post 2 by Iliya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        '2026-07-29T09:48:00.000Z',
        '0f1e4d6d2c53e59d294cc4b55edbf7647d1365429d0b5be58c01b3c19743457e72462e0612ed9a47f124edc10655fc75e1dd7f3c25792027e89c7e142e422031',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Interesting idea. I would like to see the next version.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', '2026-07-29T09:48:00.000Z',
        '0f1e4d6d2c53e59d294cc4b55edbf7647d1365429d0b5be58c01b3c19743457e72462e0612ed9a47f124edc10655fc75e1dd7f3c25792027e89c7e142e422031',
        '6fcc9cbdf157324d0613deca94e259a8246b5d79cb7add9b77ead267e67045852234c6a8163da29a25c998a6dd5ff7f42e76afdf851614e2ed05150337635cb5',
        'Interesting idea. I would like to see the next version.');


-- =====================================================
-- POSTS FOR STOYAN
-- =====================================================

-- Stoyan post 1: text
-- post_identity: a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               created_at)
VALUES ('a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Today I spent some time learning more about distributed databases and data modelling.', true, false, false,
        false, '2026-07-29T10:00:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll)
VALUES ('788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627', '2026-07-29T10:00:00.000Z',
        'a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        'Today I spent some time learning more about distributed databases and data modelling.', true, false, false,
        false);

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:00:00.000Z',
        'a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Today I spent some time learning more about distributed databases and data modelling.', true, false, false,
        false);

-- Comment 1 on Stoyan post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        '2026-07-29T10:01:00.000Z',
        '2ca06c51473a33c59ea6b90d63798eefe1080fe75e5456b263efaaafe6caf09fad4c814c739033faef0b3fc739274060fbbdaaccd0f3f95afdcdafd7c9b9a6e7',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Great work. The project is becoming more complete.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:01:00.000Z',
        '2ca06c51473a33c59ea6b90d63798eefe1080fe75e5456b263efaaafe6caf09fad4c814c739033faef0b3fc739274060fbbdaaccd0f3f95afdcdafd7c9b9a6e7',
        'a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        'Great work. The project is becoming more complete.');

-- Comment 2 on Stoyan post 1 by Mariya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        '2026-07-29T10:02:00.000Z',
        '6938d4711b6fbd7b204513ff902b004faefd67575c7a3553b5457c00161f1a5e169c13cfb443f5dc1378434cd72db2dabaf6c2c818762beca00646b1fa3a570f',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'This is a useful example and the result looks clean.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f', '2026-07-29T10:02:00.000Z',
        '6938d4711b6fbd7b204513ff902b004faefd67575c7a3553b5457c00161f1a5e169c13cfb443f5dc1378434cd72db2dabaf6c2c818762beca00646b1fa3a570f',
        'a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        'This is a useful example and the result looks clean.');

-- Comment 3 on Stoyan post 1 by Iliya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        '2026-07-29T10:03:00.000Z',
        'b5f2759c208b2ab4e3692d449975ab1c932f87a19cff767a41a076a471a028d4d53babdbdf109279966e94142fa1a7679554544918eb660887f6ff70ff5d8e90',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Good progress. Keep us updated when you add more features.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', '2026-07-29T10:03:00.000Z',
        'b5f2759c208b2ab4e3692d449975ab1c932f87a19cff767a41a076a471a028d4d53babdbdf109279966e94142fa1a7679554544918eb660887f6ff70ff5d8e90',
        'a63c1af15469612d9e254e5d7c9a32dca9c71811eddc0dd60aa81c3e59a2e8b0c4b5691d7f7a974d2e4cad96f2ab1b39dff18c1b7cd66eb46d3c2ab183775341',
        'Good progress. Keep us updated when you add more features.');

-- Stoyan post 2: image + text
-- post_identity: b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0
-- image_identity (random SHA-512): 966435cf9082edf4f4e75c2a642643bf00f945fef356ce906062c5ad5de1a5e23fff84a64abfd45c20bd517c1f57efe28359a94aefda2d28553c729ac0db5d5c

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               image_identity, created_at)
VALUES ('b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Working on a new user interface concept for the profile page.', true, true, false, false,
        '966435cf9082edf4f4e75c2a642643bf00f945fef356ce906062c5ad5de1a5e23fff84a64abfd45c20bd517c1f57efe28359a94aefda2d28553c729ac0db5d5c',
        '2026-07-29T10:15:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, image_identity)
VALUES ('788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627', '2026-07-29T10:15:00.000Z',
        'b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        'Working on a new user interface concept for the profile page.', true, true, false, false,
        '966435cf9082edf4f4e75c2a642643bf00f945fef356ce906062c5ad5de1a5e23fff84a64abfd45c20bd517c1f57efe28359a94aefda2d28553c729ac0db5d5c');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:15:00.000Z',
        'b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Working on a new user interface concept for the profile page.', true, true, false, false,
        '966435cf9082edf4f4e75c2a642643bf00f945fef356ce906062c5ad5de1a5e23fff84a64abfd45c20bd517c1f57efe28359a94aefda2d28553c729ac0db5d5c');

-- Comment 1 on Stoyan post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        '2026-07-29T10:16:00.000Z',
        'bb0bbca0dae5448a7e217cc02d301830a0e396a3901a585c849a2c486b3416559444acf8d1232ad42c7076b5af1adb732f9e79728645573309cfc1f4de2a8a94',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I like this approach. It should work well for the application.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:16:00.000Z',
        'bb0bbca0dae5448a7e217cc02d301830a0e396a3901a585c849a2c486b3416559444acf8d1232ad42c7076b5af1adb732f9e79728645573309cfc1f4de2a8a94',
        'b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        'I like this approach. It should work well for the application.');

-- Comment 2 on Stoyan post 2 by Konstantin
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        '2026-07-29T10:17:00.000Z',
        'f06b134e6e7c47e1eb969f0866f86aa0c9bc212b955d3b0f90ac066395717fcb28ff0689c2dd898c4170a19cb3d226713cd1eed9a80b24907730125add852e2f',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'Looks promising. The implementation seems very practical.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', '2026-07-29T10:17:00.000Z',
        'f06b134e6e7c47e1eb969f0866f86aa0c9bc212b955d3b0f90ac066395717fcb28ff0689c2dd898c4170a19cb3d226713cd1eed9a80b24907730125add852e2f',
        'b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        'Looks promising. The implementation seems very practical.');

-- Comment 3 on Stoyan post 2 by Tanya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        '2026-07-29T10:18:00.000Z',
        'd9983cdb5af0bd1b4e4ce695aade856c16c607f8edfb95b19bfd59a64e9cb4f9baba4fe770d8048db8fc60e1277cc421a17c425388c02cf2c2688bc161452700',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Nice work. The structure is easy to understand.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93', '2026-07-29T10:18:00.000Z',
        'd9983cdb5af0bd1b4e4ce695aade856c16c607f8edfb95b19bfd59a64e9cb4f9baba4fe770d8048db8fc60e1277cc421a17c425388c02cf2c2688bc161452700',
        'b29d832f9ca63c7fe921bae2cddf9f2d82c1c5222b96fab3b2e59d844ba602095bf6a21ea1e6b333aeb80727c9ed5d121a5601551a40fae452c20fcbf6d3fbe0',
        'Nice work. The structure is easy to understand.');


-- =====================================================
-- POSTS FOR VICTORIYA
-- =====================================================

-- Victoriya post 1: video
-- post_identity: 6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               youtube_url, created_at)
VALUES ('6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'This video gives a nice overview of software development concepts.', true, false, true, false,
        'https://www.youtube.com/watch?v=RBSGKlAvoiM', '2026-07-29T10:30:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, youtube_url)
VALUES ('d52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', '2026-07-29T10:30:00.000Z',
        '6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        'This video gives a nice overview of software development concepts.', true, false, true, false,
        'https://www.youtube.com/watch?v=RBSGKlAvoiM');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, youtube_url)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:30:00.000Z',
        '6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'This video gives a nice overview of software development concepts.', true, false, true, false,
        'https://www.youtube.com/watch?v=RBSGKlAvoiM');

-- Comment 1 on Victoriya post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        '2026-07-29T10:31:00.000Z',
        'c8098bee68f2af133946a91340dd7c0bc8ccd6c80e0f7347736d7e89a448ec572dbbcb51686295ac42378c34d8800fff8bef1e98f3901f7c25a43121c3f30cb9',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Nice update. I like how this is progressing.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:31:00.000Z',
        'c8098bee68f2af133946a91340dd7c0bc8ccd6c80e0f7347736d7e89a448ec572dbbcb51686295ac42378c34d8800fff8bef1e98f3901f7c25a43121c3f30cb9',
        '6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        'Nice update. I like how this is progressing.');

-- Comment 2 on Victoriya post 1 by Konstantin
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        '2026-07-29T10:32:00.000Z',
        '0b7eb6a5be147da1b4bf63ab531c79dcf6b24645b1f55a05c8f3cf5c18c12cd0155f27ad07d05cc85b3da0445721e7fc9e859c5281c2876920c20187d77a6731',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'This looks really good. Thanks for sharing it.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', '2026-07-29T10:32:00.000Z',
        '0b7eb6a5be147da1b4bf63ab531c79dcf6b24645b1f55a05c8f3cf5c18c12cd0155f27ad07d05cc85b3da0445721e7fc9e859c5281c2876920c20187d77a6731',
        '6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        'This looks really good. Thanks for sharing it.');

-- Comment 3 on Victoriya post 1 by Tanya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        '2026-07-29T10:33:00.000Z',
        'd2370de0bebd2bcef1f369f444547c513569a8d0f3fa168a7bcac6dc8dc734a85a7c8c88a0c76929c1a80ec8a902edfc96792e908c22ba9b6b7662d055cfb4a9',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Interesting idea. I would like to see the next version.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93', '2026-07-29T10:33:00.000Z',
        'd2370de0bebd2bcef1f369f444547c513569a8d0f3fa168a7bcac6dc8dc734a85a7c8c88a0c76929c1a80ec8a902edfc96792e908c22ba9b6b7662d055cfb4a9',
        '6e4a0409340660a28ef4a9bbe6e16450961c01c78ae853770c3682815e91e4abfe90b3ba7f42c4138002826b7baf8cc60862f5a5f2c68188acabd74034406635',
        'Interesting idea. I would like to see the next version.');

-- Victoriya post 2: image
-- post_identity: 900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4
-- image_identity (random SHA-512): 3c5845bef2b0df3f8b63fcc32165d44813839c4a70211a57240ca59ca1e116362b4d0dbc7b88636625aa329fe8014bfe4c43982e3e33ea378a5b6f892658efdd

INSERT INTO posts_by_identity (post_identity, author_identity, has_text, has_image, has_video, is_poll, image_identity,
                               created_at)
VALUES ('900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', false, true, false, false,
        '3c5845bef2b0df3f8b63fcc32165d44813839c4a70211a57240ca59ca1e116362b4d0dbc7b88636625aa329fe8014bfe4c43982e3e33ea378a5b6f892658efdd',
        '2026-07-29T10:45:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, has_text, has_image, has_video, is_poll,
                             image_identity)
VALUES ('d52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', '2026-07-29T10:45:00.000Z',
        '900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        false, true, false, false,
        '3c5845bef2b0df3f8b63fcc32165d44813839c4a70211a57240ca59ca1e116362b4d0dbc7b88636625aa329fe8014bfe4c43982e3e33ea378a5b6f892658efdd');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, has_text, has_image, has_video,
                          is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:45:00.000Z',
        '900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', false, true, false, false,
        '3c5845bef2b0df3f8b63fcc32165d44813839c4a70211a57240ca59ca1e116362b4d0dbc7b88636625aa329fe8014bfe4c43982e3e33ea378a5b6f892658efdd');

-- Comment 1 on Victoriya post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        '2026-07-29T10:46:00.000Z',
        '17ae4e7bfa7c2917d748758a5010ced5a6864215298e13f70598279eda8f28ea4a9bf7a48e19cfa6b1ceeb1f02ff6cec9aff15deb3c2613a47eb6c48402c1e81',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Great work. The project is becoming more complete.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T10:46:00.000Z',
        '17ae4e7bfa7c2917d748758a5010ced5a6864215298e13f70598279eda8f28ea4a9bf7a48e19cfa6b1ceeb1f02ff6cec9aff15deb3c2613a47eb6c48402c1e81',
        '900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        'Great work. The project is becoming more complete.');

-- Comment 2 on Victoriya post 2 by Angel
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        '2026-07-29T10:47:00.000Z',
        '97bd3f85bb6aa7bcbf283d7cc39ec4481e5734e86c19916b19e43c94e6fc7767af329928108a755048159581ebe4afb20dccb0dbe090ff0d1ab7918a48f637f7',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'This is a useful example and the result looks clean.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71', '2026-07-29T10:47:00.000Z',
        '97bd3f85bb6aa7bcbf283d7cc39ec4481e5734e86c19916b19e43c94e6fc7767af329928108a755048159581ebe4afb20dccb0dbe090ff0d1ab7918a48f637f7',
        '900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        'This is a useful example and the result looks clean.');

-- Comment 3 on Victoriya post 2 by Petur
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        '2026-07-29T10:48:00.000Z',
        'e17f20e616131a0252d6b843a43ea06a87f67aab8aa5decdeb53274c03dc186c5970ce122f8746edca0534519d7107aefb451ef8667a071b6f78ff41a67f1d9f',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Good progress. Keep us updated when you add more features.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91', '2026-07-29T10:48:00.000Z',
        'e17f20e616131a0252d6b843a43ea06a87f67aab8aa5decdeb53274c03dc186c5970ce122f8746edca0534519d7107aefb451ef8667a071b6f78ff41a67f1d9f',
        '900e7234a68be8af01a781a1ac1ee70de86c61f319c2e387c1b22da49a7fb69238e3a3958a7d7fa6c68c39855a7bef1200025e528d114296d282d3bc46ecabd4',
        'Good progress. Keep us updated when you add more features.');


-- =====================================================
-- POSTS FOR MARIYA
-- =====================================================

-- Mariya post 1: text
-- post_identity: 5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               created_at)
VALUES ('5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Finished an interesting coding task today and learned a few new things along the way.', true, false, false,
        false, '2026-07-29T11:00:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll)
VALUES ('8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f', '2026-07-29T11:00:00.000Z',
        '5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        'Finished an interesting coding task today and learned a few new things along the way.', true, false, false,
        false);

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:00:00.000Z',
        '5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Finished an interesting coding task today and learned a few new things along the way.', true, false, false,
        false);

-- Comment 1 on Mariya post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        '2026-07-29T11:01:00.000Z',
        '82a3fc2f302552d3c682b830ce3fe53f2eb56c821c83738147f1092c23bc7f66eb54b8d1d281e58b1c7c0784a2e1edcf68c566f46e6f34123621f02ef635370f',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I like this approach. It should work well for the application.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:01:00.000Z',
        '82a3fc2f302552d3c682b830ce3fe53f2eb56c821c83738147f1092c23bc7f66eb54b8d1d281e58b1c7c0784a2e1edcf68c566f46e6f34123621f02ef635370f',
        '5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        'I like this approach. It should work well for the application.');

-- Comment 2 on Mariya post 1 by Angel
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        '2026-07-29T11:02:00.000Z',
        'e9aaea3a7aacf101df98a48fb8befab48648828fe3d94fe6fe291bb09bdb20ca14d1ddbcccfdbd3fab4b92b229b85f749b17d9cbdcc36222adb92673f5fd9ae2',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Looks promising. The implementation seems very practical.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71', '2026-07-29T11:02:00.000Z',
        'e9aaea3a7aacf101df98a48fb8befab48648828fe3d94fe6fe291bb09bdb20ca14d1ddbcccfdbd3fab4b92b229b85f749b17d9cbdcc36222adb92673f5fd9ae2',
        '5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        'Looks promising. The implementation seems very practical.');

-- Comment 3 on Mariya post 1 by Petur
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        '2026-07-29T11:03:00.000Z',
        '54ea83cc808f8cb8d711b9aa519ea0668ff3da1b717c00456d1f036db3f5b1c5f99886193ea064a0e5012b71597864b328650dfbc6a5eb52cdd00a90d46bdaaf',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Nice work. The structure is easy to understand.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91', '2026-07-29T11:03:00.000Z',
        '54ea83cc808f8cb8d711b9aa519ea0668ff3da1b717c00456d1f036db3f5b1c5f99886193ea064a0e5012b71597864b328650dfbc6a5eb52cdd00a90d46bdaaf',
        '5e5cb9d182b2edc40d52f2e531d83a6196e57da0d9862ca9f0dd9ca069974a772d576cebe6a720e7e792a695edf9c6c0bf191c8048ca6199f66e200884749b3c',
        'Nice work. The structure is easy to understand.');

-- Mariya post 2: image + text
-- post_identity: 6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065
-- image_identity (random SHA-512): 17fb08fd70a8e3e03abdeecdf544a5d3f71c09bb9633648dc7682043f56cbc44f3dd51bc919d3b8b850251b3b82d5d72088050a066a5d804db993956f686ad19

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               image_identity, created_at)
VALUES ('6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Sharing a screenshot from the project I am currently working on.', true, true, false, false,
        '17fb08fd70a8e3e03abdeecdf544a5d3f71c09bb9633648dc7682043f56cbc44f3dd51bc919d3b8b850251b3b82d5d72088050a066a5d804db993956f686ad19',
        '2026-07-29T11:15:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, image_identity)
VALUES ('8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f', '2026-07-29T11:15:00.000Z',
        '6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        'Sharing a screenshot from the project I am currently working on.', true, true, false, false,
        '17fb08fd70a8e3e03abdeecdf544a5d3f71c09bb9633648dc7682043f56cbc44f3dd51bc919d3b8b850251b3b82d5d72088050a066a5d804db993956f686ad19');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:15:00.000Z',
        '6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Sharing a screenshot from the project I am currently working on.', true, true, false, false,
        '17fb08fd70a8e3e03abdeecdf544a5d3f71c09bb9633648dc7682043f56cbc44f3dd51bc919d3b8b850251b3b82d5d72088050a066a5d804db993956f686ad19');

-- Comment 1 on Mariya post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        '2026-07-29T11:16:00.000Z',
        '50a941dbfa1aa66a8545f50c3e212d9513260e0aff9e04010adccaab3cbeb489d2d44e8931873d8fa053b2f6cb43991ac0805c7a6e0efe0888586672bb3c5090',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Nice update. I like how this is progressing.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:16:00.000Z',
        '50a941dbfa1aa66a8545f50c3e212d9513260e0aff9e04010adccaab3cbeb489d2d44e8931873d8fa053b2f6cb43991ac0805c7a6e0efe0888586672bb3c5090',
        '6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        'Nice update. I like how this is progressing.');

-- Comment 2 on Mariya post 2 by Iliya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        '2026-07-29T11:17:00.000Z',
        'f5060bbe5f03ffdddb8d737d725cf68bd04b6764189e41ecd6e5f5df1e9008bb8ff18071bcfe7d3b0018c6df1b2fe909220dfd723c79dc2b1457c619089a4278',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'This looks really good. Thanks for sharing it.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', '2026-07-29T11:17:00.000Z',
        'f5060bbe5f03ffdddb8d737d725cf68bd04b6764189e41ecd6e5f5df1e9008bb8ff18071bcfe7d3b0018c6df1b2fe909220dfd723c79dc2b1457c619089a4278',
        '6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        'This looks really good. Thanks for sharing it.');

-- Comment 3 on Mariya post 2 by Georgi
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        '2026-07-29T11:18:00.000Z',
        'abbbbe8b8b375cdd75760bfba8638ff5745ebeab99dacbb04990d220c4360db703cf36cc8aea12ecc991a7f63fbcc7326bffc8af599cc634da738bf8286ba3d6',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'Interesting idea. I would like to see the next version.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', '2026-07-29T11:18:00.000Z',
        'abbbbe8b8b375cdd75760bfba8638ff5745ebeab99dacbb04990d220c4360db703cf36cc8aea12ecc991a7f63fbcc7326bffc8af599cc634da738bf8286ba3d6',
        '6d1e7245faf272008dd06dd32a6cd77ca1ef073dc8436d13258e09a1fd23c03fdd52bc9a43ca6a256405e7b909e5986ca4d0acdf97ba70e809a68da5935cc065',
        'Interesting idea. I would like to see the next version.');


-- =====================================================
-- POSTS FOR KONSTANTIN
-- =====================================================

-- Konstantin post 1: image
-- post_identity: 8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4
-- image_identity (random SHA-512): bb93d8ddf5737830ea185abe8b4f670d54f55ec342feae5e63480c057f6321691f95bfb6f53fed736e81567b2fd68e3ea2296b3db98bedf9a959e3378828406d

INSERT INTO posts_by_identity (post_identity, author_identity, has_text, has_image, has_video, is_poll, image_identity,
                               created_at)
VALUES ('8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', false, true, false, false,
        'bb93d8ddf5737830ea185abe8b4f670d54f55ec342feae5e63480c057f6321691f95bfb6f53fed736e81567b2fd68e3ea2296b3db98bedf9a959e3378828406d',
        '2026-07-29T11:30:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, has_text, has_image, has_video, is_poll,
                             image_identity)
VALUES ('c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', '2026-07-29T11:30:00.000Z',
        '8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        false, true, false, false,
        'bb93d8ddf5737830ea185abe8b4f670d54f55ec342feae5e63480c057f6321691f95bfb6f53fed736e81567b2fd68e3ea2296b3db98bedf9a959e3378828406d');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, has_text, has_image, has_video,
                          is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:30:00.000Z',
        '8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', false, true, false, false,
        'bb93d8ddf5737830ea185abe8b4f670d54f55ec342feae5e63480c057f6321691f95bfb6f53fed736e81567b2fd68e3ea2296b3db98bedf9a959e3378828406d');

-- Comment 1 on Konstantin post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        '2026-07-29T11:31:00.000Z',
        'f515a9e4746f3f01bcd9f00693079ebe2d9f0e81d56c1225b7b953d956c88622fe82848156eea84321eff95f4a719597ea51bcd55693b42a1447ca43a9f0e6e9',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Great work. The project is becoming more complete.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:31:00.000Z',
        'f515a9e4746f3f01bcd9f00693079ebe2d9f0e81d56c1225b7b953d956c88622fe82848156eea84321eff95f4a719597ea51bcd55693b42a1447ca43a9f0e6e9',
        '8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        'Great work. The project is becoming more complete.');

-- Comment 2 on Konstantin post 1 by Iliya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        '2026-07-29T11:32:00.000Z',
        '60d8a9fbfd9260a58063bdb22cecd0fe29386a626eb9e20822e69c30301bebe8b928485a5d003dbeb2a7101af0c8cf40af4f68929b9b92037c86a54945a4a289',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'This is a useful example and the result looks clean.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', '2026-07-29T11:32:00.000Z',
        '60d8a9fbfd9260a58063bdb22cecd0fe29386a626eb9e20822e69c30301bebe8b928485a5d003dbeb2a7101af0c8cf40af4f68929b9b92037c86a54945a4a289',
        '8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        'This is a useful example and the result looks clean.');

-- Comment 3 on Konstantin post 1 by Georgi
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        '2026-07-29T11:33:00.000Z',
        '6b368cab8d75220c18eaba46a5fc9b98bd6c182271f7dfa7a0c02f86031d23b34d65190b657f8cc31887ad8cc92f4673a068f86e3a72d3e381ce2d8eb1e7981f',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'Good progress. Keep us updated when you add more features.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', '2026-07-29T11:33:00.000Z',
        '6b368cab8d75220c18eaba46a5fc9b98bd6c182271f7dfa7a0c02f86031d23b34d65190b657f8cc31887ad8cc92f4673a068f86e3a72d3e381ce2d8eb1e7981f',
        '8de48c5521c8cbdb4107c105ef7903cc1d013472efb370f1c038ed55028c63499f9a673b97fdea597d96e698fabfd8e917482a87339c94161084c62bcc9592f4',
        'Good progress. Keep us updated when you add more features.');

-- Konstantin post 2: video
-- post_identity: d72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               youtube_url, created_at)
VALUES ('d72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'A useful video for anyone interested in improving their Java skills.', true, false, true, false,
        'https://www.youtube.com/watch?v=vtPkZShrvXQ', '2026-07-29T11:45:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, youtube_url)
VALUES ('c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', '2026-07-29T11:45:00.000Z',
        'd72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        'A useful video for anyone interested in improving their Java skills.', true, false, true, false,
        'https://www.youtube.com/watch?v=vtPkZShrvXQ');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, youtube_url)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:45:00.000Z',
        'd72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'A useful video for anyone interested in improving their Java skills.', true, false, true, false,
        'https://www.youtube.com/watch?v=vtPkZShrvXQ');

-- Comment 1 on Konstantin post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        '2026-07-29T11:46:00.000Z',
        '6611811e146f0e51f48dbecfdc8d9216f2df580bf1fcfe7807d39fdb3e129c3b60dfa1efac5da7dc3d95dbbf8a54a53be98fed6b8c831ecaf1c48c6a5f03a0c7',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I like this approach. It should work well for the application.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T11:46:00.000Z',
        '6611811e146f0e51f48dbecfdc8d9216f2df580bf1fcfe7807d39fdb3e129c3b60dfa1efac5da7dc3d95dbbf8a54a53be98fed6b8c831ecaf1c48c6a5f03a0c7',
        'd72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        'I like this approach. It should work well for the application.');

-- Comment 2 on Konstantin post 2 by Tanya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        '2026-07-29T11:47:00.000Z',
        'fe67d22bea3b1c4eaabd333742174b6b3d86d2772f3c22e6d0fa3be91ab49b53b00fd96f675820436d620abbab6a60649720d9ef2b125d8ffd4b2e82e96ea7d7',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Looks promising. The implementation seems very practical.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93', '2026-07-29T11:47:00.000Z',
        'fe67d22bea3b1c4eaabd333742174b6b3d86d2772f3c22e6d0fa3be91ab49b53b00fd96f675820436d620abbab6a60649720d9ef2b125d8ffd4b2e82e96ea7d7',
        'd72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        'Looks promising. The implementation seems very practical.');

-- Comment 3 on Konstantin post 2 by Stoyan
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        '2026-07-29T11:48:00.000Z',
        '8530f6e1981302d5e4a68b5cd962316506bd69c235d0f223a61e015a3ebeb203f5306d883880fb44b0dee4a3ea4f8e519a89f3899bbc3531297fa97ea050fff2',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Nice work. The structure is easy to understand.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627', '2026-07-29T11:48:00.000Z',
        '8530f6e1981302d5e4a68b5cd962316506bd69c235d0f223a61e015a3ebeb203f5306d883880fb44b0dee4a3ea4f8e519a89f3899bbc3531297fa97ea050fff2',
        'd72a984a66b22b7728c33911e47d9503bca9a64090ec1a2c2e2a018df16a4185d4c05b291e7908a255853f3bb5e791e18d88e357a83d5544364ef120e4cc6a1d',
        'Nice work. The structure is easy to understand.');


-- =====================================================
-- POSTS FOR ANGEL
-- =====================================================

-- Angel post 1: text
-- post_identity: 0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               created_at)
VALUES ('0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Testing a new API endpoint today. Everything is finally working as expected.', true, false, false, false,
        '2026-07-29T12:00:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll)
VALUES ('519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71', '2026-07-29T12:00:00.000Z',
        '0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        'Testing a new API endpoint today. Everything is finally working as expected.', true, false, false, false);

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:00:00.000Z',
        '0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Testing a new API endpoint today. Everything is finally working as expected.', true, false, false, false);

-- Comment 1 on Angel post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        '2026-07-29T12:01:00.000Z',
        'b5f86a9adb88d68a70e28e648b1b7922c8ca689c9e8828059daea9271de67e16b27087bb6732e7bd9f31b541e3910896cee619caf2c61444452fc7a65de4f468',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Nice update. I like how this is progressing.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:01:00.000Z',
        'b5f86a9adb88d68a70e28e648b1b7922c8ca689c9e8828059daea9271de67e16b27087bb6732e7bd9f31b541e3910896cee619caf2c61444452fc7a65de4f468',
        '0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        'Nice update. I like how this is progressing.');

-- Comment 2 on Angel post 1 by Tanya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        '2026-07-29T12:02:00.000Z',
        '930c1052e00c070be8b4ae9b26b1736f72c6b05119d8673ae3435719bf558965c081313d7302c4dce0299ff6231917bc22e1208319944d28bc57efae2f3f3778',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'This looks really good. Thanks for sharing it.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93', '2026-07-29T12:02:00.000Z',
        '930c1052e00c070be8b4ae9b26b1736f72c6b05119d8673ae3435719bf558965c081313d7302c4dce0299ff6231917bc22e1208319944d28bc57efae2f3f3778',
        '0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        'This looks really good. Thanks for sharing it.');

-- Comment 3 on Angel post 1 by Stoyan
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        '2026-07-29T12:03:00.000Z',
        '1f67a92e38ba7d2189fb1dcf6fa409cdd5194de1447098acd5cd2b00bfd807bd780f66da42afa9994b1bea416c5913acaeb0508cd8610cb5c707ed00d1a6bd13',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Interesting idea. I would like to see the next version.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627', '2026-07-29T12:03:00.000Z',
        '1f67a92e38ba7d2189fb1dcf6fa409cdd5194de1447098acd5cd2b00bfd807bd780f66da42afa9994b1bea416c5913acaeb0508cd8610cb5c707ed00d1a6bd13',
        '0c841308f08dee1a07db793330e90bb9e50a2f8fd681bb72816b1786c0bb3baa9ca95b2226e05323fad1eaf094b3291bb95e9fc504965fac662b523ccc6f49a5',
        'Interesting idea. I would like to see the next version.');

-- Angel post 2: image + text
-- post_identity: 695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c
-- image_identity (random SHA-512): f3df42883a564e9f1f171fa9be27697d488165e47c2d694297c49427e56f067245e48ec7f4f5b67c189782798829e2a6ac0f7ef4756d85a92fa4b459b1428e6c

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               image_identity, created_at)
VALUES ('695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Here is a quick look at the application running locally.', true, true, false, false,
        'f3df42883a564e9f1f171fa9be27697d488165e47c2d694297c49427e56f067245e48ec7f4f5b67c189782798829e2a6ac0f7ef4756d85a92fa4b459b1428e6c',
        '2026-07-29T12:15:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, image_identity)
VALUES ('519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71', '2026-07-29T12:15:00.000Z',
        '695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        'Here is a quick look at the application running locally.', true, true, false, false,
        'f3df42883a564e9f1f171fa9be27697d488165e47c2d694297c49427e56f067245e48ec7f4f5b67c189782798829e2a6ac0f7ef4756d85a92fa4b459b1428e6c');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:15:00.000Z',
        '695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Here is a quick look at the application running locally.', true, true, false, false,
        'f3df42883a564e9f1f171fa9be27697d488165e47c2d694297c49427e56f067245e48ec7f4f5b67c189782798829e2a6ac0f7ef4756d85a92fa4b459b1428e6c');

-- Comment 1 on Angel post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        '2026-07-29T12:16:00.000Z',
        '7979c419ebe826fe83679598b5fb35475fd73bfc43a587014b2967617a5ebc0baea07d3e95be5805435ad796133be6aa24eff27324e3b86d90705e8065960b07',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Great work. The project is becoming more complete.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:16:00.000Z',
        '7979c419ebe826fe83679598b5fb35475fd73bfc43a587014b2967617a5ebc0baea07d3e95be5805435ad796133be6aa24eff27324e3b86d90705e8065960b07',
        '695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        'Great work. The project is becoming more complete.');

-- Comment 2 on Angel post 2 by Petur
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        '2026-07-29T12:17:00.000Z',
        'fc5251e06927a7bf79fbd4e63211dd57bc335cfc09b03362e0f84827ca193a75e8f5b1e0d8fd5523098ce910d91c0ccecb8e19bab7db7428000b33cefd427bf8',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'This is a useful example and the result looks clean.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91', '2026-07-29T12:17:00.000Z',
        'fc5251e06927a7bf79fbd4e63211dd57bc335cfc09b03362e0f84827ca193a75e8f5b1e0d8fd5523098ce910d91c0ccecb8e19bab7db7428000b33cefd427bf8',
        '695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        'This is a useful example and the result looks clean.');

-- Comment 3 on Angel post 2 by Victoriya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        '2026-07-29T12:18:00.000Z',
        '79f8aeb0ce7faf3b20d3897ae6e99f57e246a8b91ad005c7829293d62855a8347115b10d8ff4072b8d3baca08b47b159c7163dae150c65dfdca2f014e88c8f2e',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Good progress. Keep us updated when you add more features.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('d52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', '2026-07-29T12:18:00.000Z',
        '79f8aeb0ce7faf3b20d3897ae6e99f57e246a8b91ad005c7829293d62855a8347115b10d8ff4072b8d3baca08b47b159c7163dae150c65dfdca2f014e88c8f2e',
        '695c0960288f838efa9dd645c83af9f4b9500c6a1647b3af2a35b9591c10e50e39488574bc8de887148477cdaa7a3c7993e4c85c1244321e8f24b5a1996db66c',
        'Good progress. Keep us updated when you add more features.');


-- =====================================================
-- POSTS FOR ILIYA
-- =====================================================

-- Iliya post 1: video
-- post_identity: 56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               youtube_url, created_at)
VALUES ('56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Sharing a video that helped me understand backend architecture better.', true, false, true, false,
        'https://www.youtube.com/watch?v=RBSGKlAvoiM', '2026-07-29T12:30:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, youtube_url)
VALUES ('a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', '2026-07-29T12:30:00.000Z',
        '56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        'Sharing a video that helped me understand backend architecture better.', true, false, true, false,
        'https://www.youtube.com/watch?v=RBSGKlAvoiM');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, youtube_url)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:30:00.000Z',
        '56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Sharing a video that helped me understand backend architecture better.', true, false, true, false,
        'https://www.youtube.com/watch?v=RBSGKlAvoiM');

-- Comment 1 on Iliya post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        '2026-07-29T12:31:00.000Z',
        '96fbe98eda8b1fa686e799945f895d777fc4d7ffc6bc92e64da07e17a37f3078c9dd1a1f4cdd61e588ad21e95844291274d51a109c03bcb5ac0f27444efd28b9',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I like this approach. It should work well for the application.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:31:00.000Z',
        '96fbe98eda8b1fa686e799945f895d777fc4d7ffc6bc92e64da07e17a37f3078c9dd1a1f4cdd61e588ad21e95844291274d51a109c03bcb5ac0f27444efd28b9',
        '56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        'I like this approach. It should work well for the application.');

-- Comment 2 on Iliya post 1 by Petur
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        '2026-07-29T12:32:00.000Z',
        '0b7a24ca8c2a3d7b0687967b0e6f698ed34b565f824bbb700841ba32e627d83faf3800bed0632c8e5ac697a0f40fd08a69962bbf8a83a7fc76513eae9307b21b',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Looks promising. The implementation seems very practical.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91', '2026-07-29T12:32:00.000Z',
        '0b7a24ca8c2a3d7b0687967b0e6f698ed34b565f824bbb700841ba32e627d83faf3800bed0632c8e5ac697a0f40fd08a69962bbf8a83a7fc76513eae9307b21b',
        '56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        'Looks promising. The implementation seems very practical.');

-- Comment 3 on Iliya post 1 by Victoriya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        '2026-07-29T12:33:00.000Z',
        '55e59ae8f21e224c0662adb2140cab16bcf28aa5cea937e85fdf4edcbc967c28c37d064e20b042c1c0aa3c8fefcaf8c1bfbe0d976a4c5e388d704e503f286673',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Nice work. The structure is easy to understand.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('d52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8', '2026-07-29T12:33:00.000Z',
        '55e59ae8f21e224c0662adb2140cab16bcf28aa5cea937e85fdf4edcbc967c28c37d064e20b042c1c0aa3c8fefcaf8c1bfbe0d976a4c5e388d704e503f286673',
        '56976897dfcca45ba101af9c40b5c76a82970cb11157361672d046cdec49c051d4007630d5c3ede7955acfb506d5a452d6ccdd6721686776be90cdc1c13d9984',
        'Nice work. The structure is easy to understand.');

-- Iliya post 2: image
-- post_identity: 1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d
-- image_identity (random SHA-512): 06916222fffb4a105d11dc498661784dc115725b4b0735976e019aa50d20bae1126942b22d11b1fe53a7635e2262ddcbb8ecebea027abbf65e52d0c1dc7fb54f

INSERT INTO posts_by_identity (post_identity, author_identity, has_text, has_image, has_video, is_poll, image_identity,
                               created_at)
VALUES ('1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', false, true, false, false,
        '06916222fffb4a105d11dc498661784dc115725b4b0735976e019aa50d20bae1126942b22d11b1fe53a7635e2262ddcbb8ecebea027abbf65e52d0c1dc7fb54f',
        '2026-07-29T12:45:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, has_text, has_image, has_video, is_poll,
                             image_identity)
VALUES ('a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', '2026-07-29T12:45:00.000Z',
        '1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        false, true, false, false,
        '06916222fffb4a105d11dc498661784dc115725b4b0735976e019aa50d20bae1126942b22d11b1fe53a7635e2262ddcbb8ecebea027abbf65e52d0c1dc7fb54f');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, has_text, has_image, has_video,
                          is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:45:00.000Z',
        '1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6', false, true, false, false,
        '06916222fffb4a105d11dc498661784dc115725b4b0735976e019aa50d20bae1126942b22d11b1fe53a7635e2262ddcbb8ecebea027abbf65e52d0c1dc7fb54f');

-- Comment 1 on Iliya post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        '2026-07-29T12:46:00.000Z',
        'f532d31e16b5a4f7d0403c703aa2d2ad4a61eafbba80f9e6ac0eacf9e73a15b29a4f6c41bc5614bb5963843c8253e05c4649446627655944a14ac0e3f9b3c01b',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Nice update. I like how this is progressing.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T12:46:00.000Z',
        'f532d31e16b5a4f7d0403c703aa2d2ad4a61eafbba80f9e6ac0eacf9e73a15b29a4f6c41bc5614bb5963843c8253e05c4649446627655944a14ac0e3f9b3c01b',
        '1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        'Nice update. I like how this is progressing.');

-- Comment 2 on Iliya post 2 by Georgi
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        '2026-07-29T12:47:00.000Z',
        'eec9ad9c950c9cf1a4b291ba3b714a1e98b0a3be22d01a624f663cf71ec24c99ca585cc2e8560f902719bdabc890a96973c421824f4961cf229072525e26a096',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'This looks really good. Thanks for sharing it.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', '2026-07-29T12:47:00.000Z',
        'eec9ad9c950c9cf1a4b291ba3b714a1e98b0a3be22d01a624f663cf71ec24c99ca585cc2e8560f902719bdabc890a96973c421824f4961cf229072525e26a096',
        '1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        'This looks really good. Thanks for sharing it.');

-- Comment 3 on Iliya post 2 by Mariya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        '2026-07-29T12:48:00.000Z',
        'c6f4c1e070963eed3e048f3616fedfcfdc732d3f6c55a59dd1522d75f93f64176e033abfc82bab5eac3c2ebe5909fa33967e46a7a57b454bce21a3f04d1ad915',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Interesting idea. I would like to see the next version.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f', '2026-07-29T12:48:00.000Z',
        'c6f4c1e070963eed3e048f3616fedfcfdc732d3f6c55a59dd1522d75f93f64176e033abfc82bab5eac3c2ebe5909fa33967e46a7a57b454bce21a3f04d1ad915',
        '1492477f16a62317084da8c6e19e00425cd51c1ec4919b85d31c14e289c990354bd7634a2c3096a619552545ae105586a22bd4cc96169590e7e8ab0ffe2a482d',
        'Interesting idea. I would like to see the next version.');


-- =====================================================
-- POSTS FOR TANYA
-- =====================================================

-- Tanya post 1: text
-- post_identity: f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               created_at)
VALUES ('f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'I am experimenting with a few ideas for making the application easier to use.', true, false, false, false,
        '2026-07-29T13:00:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll)
VALUES ('31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93', '2026-07-29T13:00:00.000Z',
        'f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        'I am experimenting with a few ideas for making the application easier to use.', true, false, false, false);

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T13:00:00.000Z',
        'f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'I am experimenting with a few ideas for making the application easier to use.', true, false, false, false);

-- Comment 1 on Tanya post 1 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        '2026-07-29T13:01:00.000Z',
        'ef1d29b88b38da0e4153f43a9b6b27265257124a1c62c390a8f0b76b0cea6175ebfbabb13d7edaa8438b361b01cf03be3bf6b49f660403557285ed05d9efc9c0',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Great work. The project is becoming more complete.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T13:01:00.000Z',
        'ef1d29b88b38da0e4153f43a9b6b27265257124a1c62c390a8f0b76b0cea6175ebfbabb13d7edaa8438b361b01cf03be3bf6b49f660403557285ed05d9efc9c0',
        'f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        'Great work. The project is becoming more complete.');

-- Comment 2 on Tanya post 1 by Georgi
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        '2026-07-29T13:02:00.000Z',
        'da0bac8ded9f5d6bd2b7b02867a1aa6b8227720261dc402259173f1f044cf5d75f8322f8a46fe22c0f12080c398950e45502918897888b359594b47b4ae59bd2',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'This is a useful example and the result looks clean.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551', '2026-07-29T13:02:00.000Z',
        'da0bac8ded9f5d6bd2b7b02867a1aa6b8227720261dc402259173f1f044cf5d75f8322f8a46fe22c0f12080c398950e45502918897888b359594b47b4ae59bd2',
        'f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        'This is a useful example and the result looks clean.');

-- Comment 3 on Tanya post 1 by Mariya
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        '2026-07-29T13:03:00.000Z',
        '885a8fd84b3d78e5098298cd9c86525cd49bd41cd6c4575c2f4e6a37f70931500fed3bd1c559d4036e913b4be3932622a65e270fba7111533624dfa14d63ecad',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Good progress. Keep us updated when you add more features.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f', '2026-07-29T13:03:00.000Z',
        '885a8fd84b3d78e5098298cd9c86525cd49bd41cd6c4575c2f4e6a37f70931500fed3bd1c559d4036e913b4be3932622a65e270fba7111533624dfa14d63ecad',
        'f18f8b3add6e57cbdb76078c053bf65d70cca473a47e5208f9935330867d00adcbe6eebc2d07acdd9633e1cec1c0d134c697c75ddf3374c5e5d0f5a336572401',
        'Good progress. Keep us updated when you add more features.');

-- Tanya post 2: image + text
-- post_identity: 91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c
-- image_identity (random SHA-512): 4e0af850da13cba0696a9d58c48b19e23caf3f6b71f4e8726e4a01d78bb20bda825dc40678c83111cceb34b6796340077c449699abaa4c1f3a59a5bee1929436

INSERT INTO posts_by_identity (post_identity, author_identity, content, has_text, has_image, has_video, is_poll,
                               image_identity, created_at)
VALUES ('91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'A new design idea for the dashboard. I still have a few details to improve.', true, true, false, false,
        '4e0af850da13cba0696a9d58c48b19e23caf3f6b71f4e8726e4a01d78bb20bda825dc40678c83111cceb34b6796340077c449699abaa4c1f3a59a5bee1929436',
        '2026-07-29T13:15:00.000Z');

INSERT INTO posts_by_author (author_identity, created_at, post_identity, content, has_text, has_image, has_video,
                             is_poll, image_identity)
VALUES ('31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93', '2026-07-29T13:15:00.000Z',
        '91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        'A new design idea for the dashboard. I still have a few details to improve.', true, true, false, false,
        '4e0af850da13cba0696a9d58c48b19e23caf3f6b71f4e8726e4a01d78bb20bda825dc40678c83111cceb34b6796340077c449699abaa4c1f3a59a5bee1929436');

INSERT INTO feed_by_user (user_identity, created_at, post_identity, author_identity, content, has_text, has_image,
                          has_video, is_poll, image_identity)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T13:15:00.000Z',
        '91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'A new design idea for the dashboard. I still have a few details to improve.', true, true, false, false,
        '4e0af850da13cba0696a9d58c48b19e23caf3f6b71f4e8726e4a01d78bb20bda825dc40678c83111cceb34b6796340077c449699abaa4c1f3a59a5bee1929436');

-- Comment 1 on Tanya post 2 by Me
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        '2026-07-29T13:16:00.000Z',
        'f1e0dda9f7505a51fe8191aa52e15c4bbf5aa59df38013f81174f3f6c2b16d6f7ef3d12d194cb4133db2fec1b7591727029eeb9a10c139eee1ca2ba616f2aa66',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I like this approach. It should work well for the application.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b', '2026-07-29T13:16:00.000Z',
        'f1e0dda9f7505a51fe8191aa52e15c4bbf5aa59df38013f81174f3f6c2b16d6f7ef3d12d194cb4133db2fec1b7591727029eeb9a10c139eee1ca2ba616f2aa66',
        '91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        'I like this approach. It should work well for the application.');

-- Comment 2 on Tanya post 2 by Stoyan
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        '2026-07-29T13:17:00.000Z',
        'bb8641a18fdf6071be4ca012365e32706ff5b6fc8d08049ab5e3c590d3244e25d123b0f6cc22d4d207b99bae1bbc191df86dc68a28330c2da3e1a81fb1aae6b2',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Looks promising. The implementation seems very practical.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627', '2026-07-29T13:17:00.000Z',
        'bb8641a18fdf6071be4ca012365e32706ff5b6fc8d08049ab5e3c590d3244e25d123b0f6cc22d4d207b99bae1bbc191df86dc68a28330c2da3e1a81fb1aae6b2',
        '91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        'Looks promising. The implementation seems very practical.');

-- Comment 3 on Tanya post 2 by Konstantin
INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        '2026-07-29T13:18:00.000Z',
        '04601608fb48eb922cdc68de8df1d631cc8ca2b05bcf885b683a8f9b10977e5c7e3d0bbc7f4cc5876cd6da2f24db65fa8814aa41e241a8d02a118769b142fd7e',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'Nice work. The structure is easy to understand.');

INSERT INTO comments_by_author (author_identity, created_at, comment_identity, post_identity, content)
VALUES ('c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85', '2026-07-29T13:18:00.000Z',
        '04601608fb48eb922cdc68de8df1d631cc8ca2b05bcf885b683a8f9b10977e5c7e3d0bbc7f4cc5876cd6da2f24db65fa8814aa41e241a8d02a118769b142fd7e',
        '91692344efdfae16a8018ed04954cf3b7190af2d4fc63387fcc35ba2dcba742b7b68167d39fc0d9311f6cb39916a132c902ef4e2829f765bc0fb34360211a15c',
        'Nice work. The structure is easy to understand.');

-- =========================================================
-- VTU Students
-- =========================================================

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Hi everyone! Great to see so many VTU students here. What are you studying, and which year are you in?',
        true,
        false,
        false,
        false,
        '2026-12-10 07:12:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Hi everyone! Great to see so many VTU students here. What are you studying, and which year are you in?',
        true,
        false,
        false,
        false,
        '2026-12-10 07:12:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Hi everyone! Great to see so many VTU students here. What are you studying, and which year are you in?',
        true,
        false,
        false,
        false,
        '2026-12-10 07:12:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e94dcf1f6c08b88c6df249207c0831b9da24c4fbc3685931d6b9aca9fd9f33d6',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Does anyone have a good set of notes for the algorithms course? I missed two lectures and I''m trying to catch up before the exam.',
        true,
        false,
        false,
        false,
        '2026-12-11 12:41:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e94dcf1f6c08b88c6df249207c0831b9da24c4fbc3685931d6b9aca9fd9f33d6',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Does anyone have a good set of notes for the algorithms course? I missed two lectures and I''m trying to catch up before the exam.',
        true,
        false,
        false,
        false,
        '2026-12-11 12:41:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e94dcf1f6c08b88c6df249207c0831b9da24c4fbc3685931d6b9aca9fd9f33d6',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Does anyone have a good set of notes for the algorithms course? I missed two lectures and I''m trying to catch up before the exam.',
        true,
        false,
        false,
        false,
        '2026-12-11 12:41:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'The view of Tsarevets on the way to lectures this morning was amazing. Sometimes I forget how lucky we are to study in this city.',
        true,
        false,
        false,
        false,
        '2026-12-12 17:02:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'The view of Tsarevets on the way to lectures this morning was amazing. Sometimes I forget how lucky we are to study in this city.',
        true,
        false,
        false,
        false,
        '2026-12-12 17:02:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'The view of Tsarevets on the way to lectures this morning was amazing. Sometimes I forget how lucky we are to study in this city.',
        true,
        false,
        false,
        false,
        '2026-12-12 17:02:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0449a4c5edf8c339593eed13fad7c7789d49eda70074445caed88ff3bf6b6591',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Looking for two people to join a study group. We meet in the library twice a week and go through the material together.',
        true,
        false,
        false,
        false,
        '2026-12-13 07:33:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0449a4c5edf8c339593eed13fad7c7789d49eda70074445caed88ff3bf6b6591',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Looking for two people to join a study group. We meet in the library twice a week and go through the material together.',
        true,
        false,
        false,
        false,
        '2026-12-13 07:33:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0449a4c5edf8c339593eed13fad7c7789d49eda70074445caed88ff3bf6b6591',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Looking for two people to join a study group. We meet in the library twice a week and go through the material together.',
        true,
        false,
        false,
        false,
        '2026-12-13 07:33:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'What''s your favourite quiet place to study in Veliko Tarnovo? The library gets really full before exams.',
        true,
        false,
        false,
        false,
        '2026-12-14 12:02:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'What''s your favourite quiet place to study in Veliko Tarnovo? The library gets really full before exams.',
        true,
        false,
        false,
        false,
        '2026-12-14 12:02:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'What''s your favourite quiet place to study in Veliko Tarnovo? The library gets really full before exams.',
        true,
        false,
        false,
        false,
        '2026-12-14 12:02:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('4ef34767860fa50bc657f8cd2efd5d9f95e8e9a9cf61bfd9779b3a980e896d25',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Reminder to check the exam schedule early this time. Last semester I found out about a room change ten minutes before the start.',
        true,
        false,
        false,
        false,
        '2026-12-15 17:23:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('4ef34767860fa50bc657f8cd2efd5d9f95e8e9a9cf61bfd9779b3a980e896d25',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Reminder to check the exam schedule early this time. Last semester I found out about a room change ten minutes before the start.',
        true,
        false,
        false,
        false,
        '2026-12-15 17:23:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('4ef34767860fa50bc657f8cd2efd5d9f95e8e9a9cf61bfd9779b3a980e896d25',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Reminder to check the exam schedule early this time. Last semester I found out about a room change ten minutes before the start.',
        true,
        false,
        false,
        false,
        '2026-12-15 17:23:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Is anyone else commuting from another city for part-time classes? It would be great to share travel tips or even a car.',
        true,
        false,
        false,
        false,
        '2026-12-16 07:54:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Is anyone else commuting from another city for part-time classes? It would be great to share travel tips or even a car.',
        true,
        false,
        false,
        false,
        '2026-12-16 07:54:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Is anyone else commuting from another city for part-time classes? It would be great to share travel tips or even a car.',
        true,
        false,
        false,
        false,
        '2026-12-16 07:54:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('797134e3c76ad378ad63d798085cf9360210213325f3f23ae21d86462c5d92dc',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'I just handed in my last course project for the semester. Good luck to everyone who is still working on theirs!',
        true,
        false,
        false,
        false,
        '2026-12-17 12:23:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('797134e3c76ad378ad63d798085cf9360210213325f3f23ae21d86462c5d92dc',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'I just handed in my last course project for the semester. Good luck to everyone who is still working on theirs!',
        true,
        false,
        false,
        false,
        '2026-12-17 12:23:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('797134e3c76ad378ad63d798085cf9360210213325f3f23ae21d86462c5d92dc',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'I just handed in my last course project for the semester. Good luck to everyone who is still working on theirs!',
        true,
        false,
        false,
        false,
        '2026-12-17 12:23:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Has anyone here taken part in Erasmus? I''m thinking about applying and would love to hear how it went.',
        true,
        false,
        false,
        false,
        '2026-12-18 17:44:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Has anyone here taken part in Erasmus? I''m thinking about applying and would love to hear how it went.',
        true,
        false,
        false,
        false,
        '2026-12-18 17:44:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Has anyone here taken part in Erasmus? I''m thinking about applying and would love to hear how it went.',
        true,
        false,
        false,
        false,
        '2026-12-18 17:44:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('af7e4c243409645c7725374d73240b283d1994086675629ff6d9be5d910c0218',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Selling a few textbooks from first and second year in very good condition. Write to me if you want the list.',
        true,
        false,
        false,
        false,
        '2026-12-19 07:15:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('af7e4c243409645c7725374d73240b283d1994086675629ff6d9be5d910c0218',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Selling a few textbooks from first and second year in very good condition. Write to me if you want the list.',
        true,
        false,
        false,
        false,
        '2026-12-19 07:15:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('af7e4c243409645c7725374d73240b283d1994086675629ff6d9be5d910c0218',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Selling a few textbooks from first and second year in very good condition. Write to me if you want the list.',
        true,
        false,
        false,
        false,
        '2026-12-19 07:15:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Can anyone recommend a good place for lunch near the university? I''m getting tired of eating the same sandwich every day.',
        true,
        false,
        false,
        false,
        '2026-12-20 12:44:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Can anyone recommend a good place for lunch near the university? I''m getting tired of eating the same sandwich every day.',
        true,
        false,
        false,
        false,
        '2026-12-20 12:44:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Can anyone recommend a good place for lunch near the university? I''m getting tired of eating the same sandwich every day.',
        true,
        false,
        false,
        false,
        '2026-12-20 12:44:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0e0468ddd7e1a71016008a02526c4aed94bae61d56ef2087c438a57b7ba46c19',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Formal languages and automata finally started to make sense once I drew the state diagrams by hand. Highly recommend it if you''re stuck.',
        true,
        false,
        false,
        false,
        '2026-12-21 17:05:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0e0468ddd7e1a71016008a02526c4aed94bae61d56ef2087c438a57b7ba46c19',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Formal languages and automata finally started to make sense once I drew the state diagrams by hand. Highly recommend it if you''re stuck.',
        true,
        false,
        false,
        false,
        '2026-12-21 17:05:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0e0468ddd7e1a71016008a02526c4aed94bae61d56ef2087c438a57b7ba46c19',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Formal languages and automata finally started to make sense once I drew the state diagrams by hand. Highly recommend it if you''re stuck.',
        true,
        false,
        false,
        false,
        '2026-12-21 17:05:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Happy holidays to all VTU students! Get some rest, spend time with your families and come back fresh for the exam session.',
        true,
        false,
        false,
        false,
        '2026-12-22 07:36:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Happy holidays to all VTU students! Get some rest, spend time with your families and come back fresh for the exam session.',
        true,
        false,
        false,
        false,
        '2026-12-22 07:36:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'c618b165b455a1bbb4bff8574ec56f70d49f47c901b154493417a2b02ea825c26cb0bd592298995fb3f5d61b7367ee5d9051793448ef3d258fc415fa278ed519',
        'Happy holidays to all VTU students! Get some rest, spend time with your families and come back fresh for the exam session.',
        true,
        false,
        false,
        false,
        '2026-12-22 07:36:00.000+0000');

-- =========================================================
-- Java Developers
-- =========================================================

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Hello, Java people! Which Java version are you running in production right now? We recently moved to 21.',
        true,
        false,
        false,
        false,
        '2026-12-10 12:34:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Hello, Java people! Which Java version are you running in production right now? We recently moved to 21.',
        true,
        false,
        false,
        false,
        '2026-12-10 12:34:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Hello, Java people! Which Java version are you running in production right now? We recently moved to 21.',
        true,
        false,
        false,
        false,
        '2026-12-10 12:34:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('d89a58fca6f0ebcf49289551eeae3dfdb516bff981308950c7223fd35e23b993',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Virtual threads made our blocking code a lot simpler. Has anyone else replaced a reactive service with them?',
        true,
        false,
        false,
        false,
        '2026-12-11 17:55:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('d89a58fca6f0ebcf49289551eeae3dfdb516bff981308950c7223fd35e23b993',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Virtual threads made our blocking code a lot simpler. Has anyone else replaced a reactive service with them?',
        true,
        false,
        false,
        false,
        '2026-12-11 17:55:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('d89a58fca6f0ebcf49289551eeae3dfdb516bff981308950c7223fd35e23b993',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Virtual threads made our blocking code a lot simpler. Has anyone else replaced a reactive service with them?',
        true,
        false,
        false,
        false,
        '2026-12-11 17:55:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Small reminder: prefer constructor injection over field injection in Spring. Your dependencies become explicit and your tests get much easier to write.',
        true,
        false,
        false,
        false,
        '2026-12-12 07:26:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Small reminder: prefer constructor injection over field injection in Spring. Your dependencies become explicit and your tests get much easier to write.',
        true,
        false,
        false,
        false,
        '2026-12-12 07:26:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Small reminder: prefer constructor injection over field injection in Spring. Your dependencies become explicit and your tests get much easier to write.',
        true,
        false,
        false,
        false,
        '2026-12-12 07:26:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('9320457facef847686f973db2fe2f62648f95ced55fb0e453df8ebcb3f386249',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'I spent three hours on a LazyInitializationException today. The fix was a single fetch join. How was your day?',
        true,
        false,
        false,
        false,
        '2026-12-13 12:55:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('9320457facef847686f973db2fe2f62648f95ced55fb0e453df8ebcb3f386249',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'I spent three hours on a LazyInitializationException today. The fix was a single fetch join. How was your day?',
        true,
        false,
        false,
        false,
        '2026-12-13 12:55:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('9320457facef847686f973db2fe2f62648f95ced55fb0e453df8ebcb3f386249',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'I spent three hours on a LazyInitializationException today. The fix was a single fetch join. How was your day?',
        true,
        false,
        false,
        false,
        '2026-12-13 12:55:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'What do you use for integration tests? Testcontainers has been a great choice for us, especially with Kafka and PostgreSQL.',
        true,
        false,
        false,
        false,
        '2026-12-14 17:16:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'What do you use for integration tests? Testcontainers has been a great choice for us, especially with Kafka and PostgreSQL.',
        true,
        false,
        false,
        false,
        '2026-12-14 17:16:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'What do you use for integration tests? Testcontainers has been a great choice for us, especially with Kafka and PostgreSQL.',
        true,
        false,
        false,
        false,
        '2026-12-14 17:16:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('60dafa85deeb720ef2572ee2cfe34b169de0b9a9b0ad7aae8882b8e730d7a0c5',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Records are perfect for DTOs. Less boilerplate, immutable by default and very easy to read in code reviews.',
        true,
        false,
        false,
        false,
        '2026-12-15 07:47:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('60dafa85deeb720ef2572ee2cfe34b169de0b9a9b0ad7aae8882b8e730d7a0c5',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Records are perfect for DTOs. Less boilerplate, immutable by default and very easy to read in code reviews.',
        true,
        false,
        false,
        false,
        '2026-12-15 07:47:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('60dafa85deeb720ef2572ee2cfe34b169de0b9a9b0ad7aae8882b8e730d7a0c5',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Records are perfect for DTOs. Less boilerplate, immutable by default and very easy to read in code reviews.',
        true,
        false,
        false,
        false,
        '2026-12-15 07:47:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Can someone explain how you handle duplicate messages in Kafka consumers? I''m looking at storing processed message ids, but I''d like to hear other ideas.',
        true,
        false,
        false,
        false,
        '2026-12-16 12:16:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Can someone explain how you handle duplicate messages in Kafka consumers? I''m looking at storing processed message ids, but I''d like to hear other ideas.',
        true,
        false,
        false,
        false,
        '2026-12-16 12:16:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Can someone explain how you handle duplicate messages in Kafka consumers? I''m looking at storing processed message ids, but I''d like to hear other ideas.',
        true,
        false,
        false,
        false,
        '2026-12-16 12:16:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('fa38d72afa41aed0bf003b92e66680bcff0e4dabe212b3dbc52b6b875f0c3f80',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'If your Spring transaction doesn''t roll back, check whether you''re throwing a checked exception. By default only unchecked exceptions trigger a rollback.',
        true,
        false,
        false,
        false,
        '2026-12-17 17:37:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('fa38d72afa41aed0bf003b92e66680bcff0e4dabe212b3dbc52b6b875f0c3f80',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'If your Spring transaction doesn''t roll back, check whether you''re throwing a checked exception. By default only unchecked exceptions trigger a rollback.',
        true,
        false,
        false,
        false,
        '2026-12-17 17:37:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('fa38d72afa41aed0bf003b92e66680bcff0e4dabe212b3dbc52b6b875f0c3f80',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'If your Spring transaction doesn''t roll back, check whether you''re throwing a checked exception. By default only unchecked exceptions trigger a rollback.',
        true,
        false,
        false,
        false,
        '2026-12-17 17:37:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Which book helped you the most as a Java developer? For me it was Effective Java by Joshua Bloch.',
        true,
        false,
        false,
        false,
        '2026-12-18 07:08:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Which book helped you the most as a Java developer? For me it was Effective Java by Joshua Bloch.',
        true,
        false,
        false,
        false,
        '2026-12-18 07:08:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Which book helped you the most as a Java developer? For me it was Effective Java by Joshua Bloch.',
        true,
        false,
        false,
        false,
        '2026-12-18 07:08:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('2f18eb806c3a7b8282bf781be35a638331cd4cf1f1acbfcd75a05a272d998a09',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Preparing for a Java interview next week. Which topics do you get asked about most often? So far I''m reviewing collections, concurrency and Spring.',
        true,
        false,
        false,
        false,
        '2026-12-19 12:37:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('2f18eb806c3a7b8282bf781be35a638331cd4cf1f1acbfcd75a05a272d998a09',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Preparing for a Java interview next week. Which topics do you get asked about most often? So far I''m reviewing collections, concurrency and Spring.',
        true,
        false,
        false,
        false,
        '2026-12-19 12:37:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('2f18eb806c3a7b8282bf781be35a638331cd4cf1f1acbfcd75a05a272d998a09',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Preparing for a Java interview next week. Which topics do you get asked about most often? So far I''m reviewing collections, concurrency and Spring.',
        true,
        false,
        false,
        false,
        '2026-12-19 12:37:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Tip of the day: calling a @Transactional method from another method in the same class skips the Spring proxy, so no transaction is started.',
        true,
        false,
        false,
        false,
        '2026-12-20 17:58:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Tip of the day: calling a @Transactional method from another method in the same class skips the Spring proxy, so no transaction is started.',
        true,
        false,
        false,
        false,
        '2026-12-20 17:58:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Tip of the day: calling a @Transactional method from another method in the same class skips the Spring proxy, so no transaction is started.',
        true,
        false,
        false,
        false,
        '2026-12-20 17:58:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('a2308d39932aebc8dfa90a5b33c64ed2549c4e49e8d5d3fb1c47462fb4b0a963',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'We split our monolith into microservices last year. Honest opinion: start with fewer services than you think you need.',
        true,
        false,
        false,
        false,
        '2026-12-21 07:29:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('a2308d39932aebc8dfa90a5b33c64ed2549c4e49e8d5d3fb1c47462fb4b0a963',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'We split our monolith into microservices last year. Honest opinion: start with fewer services than you think you need.',
        true,
        false,
        false,
        false,
        '2026-12-21 07:29:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('a2308d39932aebc8dfa90a5b33c64ed2549c4e49e8d5d3fb1c47462fb4b0a963',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'We split our monolith into microservices last year. Honest opinion: start with fewer services than you think you need.',
        true,
        false,
        false,
        false,
        '2026-12-21 07:29:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Has anyone modelled a social feed in Cassandra? I''m using one table per query and would like to compare approaches.',
        true,
        false,
        false,
        false,
        '2026-12-22 12:58:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Has anyone modelled a social feed in Cassandra? I''m using one table per query and would like to compare approaches.',
        true,
        false,
        false,
        false,
        '2026-12-22 12:58:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'a503cd186622eaf31aebb561f159476cafcebadbc3e6d019b9b2eb85a6d4215600690efe6ff26247795ecee7af333bf45f607812065096e6888977d544e8ad91',
        'Has anyone modelled a social feed in Cassandra? I''m using one table per query and would like to compare approaches.',
        true,
        false,
        false,
        false,
        '2026-12-22 12:58:00.000+0000');

-- =========================================================
-- Master Thesis Projects
-- =========================================================

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Welcome, everyone! Tell us the topic of your master thesis and how far along you are.',
        true,
        false,
        false,
        false,
        '2026-12-10 17:48:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Welcome, everyone! Tell us the topic of your master thesis and how far along you are.',
        true,
        false,
        false,
        false,
        '2026-12-10 17:48:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Welcome, everyone! Tell us the topic of your master thesis and how far along you are.',
        true,
        false,
        false,
        false,
        '2026-12-10 17:48:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('80b91daecf60d4691e441b18ab903c18b248f20caabe89c192a0a89e746e35d6',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'How did you choose your thesis topic? I have three ideas and can''t decide which one is realistic for a single semester.',
        true,
        false,
        false,
        false,
        '2026-12-11 07:19:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('80b91daecf60d4691e441b18ab903c18b248f20caabe89c192a0a89e746e35d6',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'How did you choose your thesis topic? I have three ideas and can''t decide which one is realistic for a single semester.',
        true,
        false,
        false,
        false,
        '2026-12-11 07:19:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('80b91daecf60d4691e441b18ab903c18b248f20caabe89c192a0a89e746e35d6',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'How did you choose your thesis topic? I have three ideas and can''t decide which one is realistic for a single semester.',
        true,
        false,
        false,
        false,
        '2026-12-11 07:19:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'My advice after finishing the first chapter: write down every source as you read it. Searching for references at the end is painful.',
        true,
        false,
        false,
        false,
        '2026-12-12 12:48:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'My advice after finishing the first chapter: write down every source as you read it. Searching for references at the end is painful.',
        true,
        false,
        false,
        false,
        '2026-12-12 12:48:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'My advice after finishing the first chapter: write down every source as you read it. Searching for references at the end is painful.',
        true,
        false,
        false,
        false,
        '2026-12-12 12:48:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('07906b9988ad416d3b6494337d6b35559b3f350a029efdfad8f9be9e39fca5a8',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Looking for people willing to test the prototype from my thesis. It takes about ten minutes and your feedback would help a lot.',
        true,
        false,
        false,
        false,
        '2026-12-13 17:09:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('07906b9988ad416d3b6494337d6b35559b3f350a029efdfad8f9be9e39fca5a8',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Looking for people willing to test the prototype from my thesis. It takes about ten minutes and your feedback would help a lot.',
        true,
        false,
        false,
        false,
        '2026-12-13 17:09:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('07906b9988ad416d3b6494337d6b35559b3f350a029efdfad8f9be9e39fca5a8',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Looking for people willing to test the prototype from my thesis. It takes about ten minutes and your feedback would help a lot.',
        true,
        false,
        false,
        false,
        '2026-12-13 17:09:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'How many pages is your literature review? Mine keeps growing and I''m not sure where to stop.',
        true,
        false,
        false,
        false,
        '2026-12-14 07:40:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'How many pages is your literature review? Mine keeps growing and I''m not sure where to stop.',
        true,
        false,
        false,
        false,
        '2026-12-14 07:40:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'How many pages is your literature review? Mine keeps growing and I''m not sure where to stop.',
        true,
        false,
        false,
        false,
        '2026-12-14 07:40:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('b47bbac7df68cf30e61f1375b506029a8f8fd0d14d585d6addc8e2f83e1e638f',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Had a meeting with my supervisor today and got really useful feedback. Don''t wait until the chapter is perfect before you show it to someone.',
        true,
        false,
        false,
        false,
        '2026-12-15 12:09:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('b47bbac7df68cf30e61f1375b506029a8f8fd0d14d585d6addc8e2f83e1e638f',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Had a meeting with my supervisor today and got really useful feedback. Don''t wait until the chapter is perfect before you show it to someone.',
        true,
        false,
        false,
        false,
        '2026-12-15 12:09:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('b47bbac7df68cf30e61f1375b506029a8f8fd0d14d585d6addc8e2f83e1e638f',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Had a meeting with my supervisor today and got really useful feedback. Don''t wait until the chapter is perfect before you show it to someone.',
        true,
        false,
        false,
        false,
        '2026-12-15 12:09:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Is anyone writing their thesis in LaTeX? I''m wondering if it''s worth switching from Word when I''m already halfway through.',
        true,
        false,
        false,
        false,
        '2026-12-16 17:30:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Is anyone writing their thesis in LaTeX? I''m wondering if it''s worth switching from Word when I''m already halfway through.',
        true,
        false,
        false,
        false,
        '2026-12-16 17:30:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Is anyone writing their thesis in LaTeX? I''m wondering if it''s worth switching from Word when I''m already halfway through.',
        true,
        false,
        false,
        false,
        '2026-12-16 17:30:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('fed09b989a002ac0582420fbd50ece2b98041299a2ad476f53abde20f31b8b06',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'I''m comparing monolithic and microservice architectures in my thesis. If you know good papers on the topic, please share them.',
        true,
        false,
        false,
        false,
        '2026-12-17 07:01:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('fed09b989a002ac0582420fbd50ece2b98041299a2ad476f53abde20f31b8b06',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'I''m comparing monolithic and microservice architectures in my thesis. If you know good papers on the topic, please share them.',
        true,
        false,
        false,
        false,
        '2026-12-17 07:01:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('fed09b989a002ac0582420fbd50ece2b98041299a2ad476f53abde20f31b8b06',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'I''m comparing monolithic and microservice architectures in my thesis. If you know good papers on the topic, please share them.',
        true,
        false,
        false,
        false,
        '2026-12-17 07:01:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Setting a goal of 300 words a day has worked much better for me than trying to write a whole chapter over the weekend.',
        true,
        false,
        false,
        false,
        '2026-12-18 12:30:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Setting a goal of 300 words a day has worked much better for me than trying to write a whole chapter over the weekend.',
        true,
        false,
        false,
        false,
        '2026-12-18 12:30:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Setting a goal of 300 words a day has worked much better for me than trying to write a whole chapter over the weekend.',
        true,
        false,
        false,
        false,
        '2026-12-18 12:30:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('9991acf32fb3ccced82c3e97ffa60ec344a2775fc219dab98b0d4fa249bf22a3',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'What tools do you use for diagrams? I need clear architecture and sequence diagrams for the practical part.',
        true,
        false,
        false,
        false,
        '2026-12-19 17:51:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('9991acf32fb3ccced82c3e97ffa60ec344a2775fc219dab98b0d4fa249bf22a3',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'What tools do you use for diagrams? I need clear architecture and sequence diagrams for the practical part.',
        true,
        false,
        false,
        false,
        '2026-12-19 17:51:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('9991acf32fb3ccced82c3e97ffa60ec344a2775fc219dab98b0d4fa249bf22a3',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'What tools do you use for diagrams? I need clear architecture and sequence diagrams for the practical part.',
        true,
        false,
        false,
        false,
        '2026-12-19 17:51:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Back up your thesis in at least two places. My laptop stopped working yesterday and the cloud copy saved me.',
        true,
        false,
        false,
        false,
        '2026-12-20 07:22:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Back up your thesis in at least two places. My laptop stopped working yesterday and the cloud copy saved me.',
        true,
        false,
        false,
        false,
        '2026-12-20 07:22:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Back up your thesis in at least two places. My laptop stopped working yesterday and the cloud copy saved me.',
        true,
        false,
        false,
        false,
        '2026-12-20 07:22:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e2234e831df405b8c330ffccb673912e7736a070a67d9544b86f2ee23ad9fbda',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'For those who already defended: what kind of questions did the committee ask, and how long was your presentation?',
        true,
        false,
        false,
        false,
        '2026-12-21 12:51:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e2234e831df405b8c330ffccb673912e7736a070a67d9544b86f2ee23ad9fbda',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'For those who already defended: what kind of questions did the committee ask, and how long was your presentation?',
        true,
        false,
        false,
        false,
        '2026-12-21 12:51:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('e2234e831df405b8c330ffccb673912e7736a070a67d9544b86f2ee23ad9fbda',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'For those who already defended: what kind of questions did the committee ask, and how long was your presentation?',
        true,
        false,
        false,
        false,
        '2026-12-21 12:51:00.000+0000');

INSERT INTO posts_by_identity (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Just finished the first full draft! There''s still a lot to edit, but it feels great to finally see everything in one document.',
        true,
        false,
        false,
        false,
        '2026-12-22 17:12:00.000+0000');

INSERT INTO posts_by_author (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Just finished the first full draft! There''s still a lot to edit, but it feels great to finally see everything in one document.',
        true,
        false,
        false,
        false,
        '2026-12-22 17:12:00.000+0000');

INSERT INTO posts_by_group (post_identity, author_identity, group_identity, content, has_text, has_image, has_video, is_poll, created_at)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        '4b219329051054e53ab7960926d09ea7bbb1177a263706a1eead03c46c2c57fb93e4fe23860f153198bbc1eb754adc0a44c704d35a722a097d43870d315a9a55',
        'Just finished the first full draft! There''s still a lot to edit, but it feels great to finally see everything in one document.',
        true,
        false,
        false,
        false,
        '2026-12-22 17:12:00.000+0000');

-- =========================================================
-- VTU Students
-- =========================================================

-- Post: Hi everyone! Great to see so many VTU students here. What are you stud

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '2026-12-10 07:59:00.000+0000',
        '9ad909db3776e5b1971838b22d77a25121bc213fbbd9fa469d004d0278cb3752',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'Hi! Second year, computer science here.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '2026-12-10 07:59:00.000+0000',
        '9ad909db3776e5b1971838b22d77a25121bc213fbbd9fa469d004d0278cb3752',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'Hi! Second year, computer science here.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '2026-12-10 09:30:00.000+0000',
        'c1243ecfe2df655a171511e6f763eb79dd92d32e0cd0da8eeb9bada81d707d22',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Nice to meet you all! I''m doing a part-time master''s degree.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '2026-12-10 09:30:00.000+0000',
        'c1243ecfe2df655a171511e6f763eb79dd92d32e0cd0da8eeb9bada81d707d22',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Nice to meet you all! I''m doing a part-time master''s degree.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '2026-12-10 12:48:00.000+0000',
        '73c62975c0dcb26c2cac074a5cac4b492bcef8453ffe4562b6124ca9b09dac0e',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Third year, and already thinking about the final exams.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('bec2eeda16e89cc86b29fc3e38618c2648fd73f9ad3a0a378518b12c5b2c7bc8',
        '2026-12-10 12:48:00.000+0000',
        '73c62975c0dcb26c2cac074a5cac4b492bcef8453ffe4562b6124ca9b09dac0e',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Third year, and already thinking about the final exams.');

-- Post: Does anyone have a good set of notes for the algorithms course? I miss

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e94dcf1f6c08b88c6df249207c0831b9da24c4fbc3685931d6b9aca9fd9f33d6',
        '2026-12-11 13:39:00.000+0000',
        'c8b232c090732a6921dd0a9e83f86751f411837100a1b21f8317617f79c63118',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'I have notes from most of the lectures. I''ll scan them tonight and share them here.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e94dcf1f6c08b88c6df249207c0831b9da24c4fbc3685931d6b9aca9fd9f33d6',
        '2026-12-11 13:39:00.000+0000',
        'c8b232c090732a6921dd0a9e83f86751f411837100a1b21f8317617f79c63118',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'I have notes from most of the lectures. I''ll scan them tonight and share them here.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e94dcf1f6c08b88c6df249207c0831b9da24c4fbc3685931d6b9aca9fd9f33d6',
        '2026-12-11 15:10:00.000+0000',
        'ecfc337d4c499b3112015c95c8667760bd79ad235a0df2372aaeaa8196a941ef',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Could you share them with me too? I missed the one on graphs.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e94dcf1f6c08b88c6df249207c0831b9da24c4fbc3685931d6b9aca9fd9f33d6',
        '2026-12-11 15:10:00.000+0000',
        'ecfc337d4c499b3112015c95c8667760bd79ad235a0df2372aaeaa8196a941ef',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Could you share them with me too? I missed the one on graphs.');

-- Post: The view of Tsarevets on the way to lectures this morning was amazing.

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '2026-12-12 18:11:00.000+0000',
        'f34499eed46426455d4686d2af7ec76403bc552e74ab7bb814a243fe226faa75',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Especially in the morning fog. It never gets old!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '2026-12-12 18:11:00.000+0000',
        'f34499eed46426455d4686d2af7ec76403bc552e74ab7bb814a243fe226faa75',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Especially in the morning fog. It never gets old!');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '2026-12-12 19:42:00.000+0000',
        '8565637aa7e17a79e6a8aea056da46bd6ea098ded6b1c34890db58605ae89158',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Next time take a photo and post it here.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '2026-12-12 19:42:00.000+0000',
        '8565637aa7e17a79e6a8aea056da46bd6ea098ded6b1c34890db58605ae89158',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Next time take a photo and post it here.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '2026-12-12 23:00:00.000+0000',
        '7517f165ab8d38a77e113650199130600929bba269bba5c8b41d402be4310177',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I walk past it every day and still stop to look.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('6c835acdc02f7dac25d4123130efc16de5494481fa27231026692396e3733d2a',
        '2026-12-12 23:00:00.000+0000',
        '7517f165ab8d38a77e113650199130600929bba269bba5c8b41d402be4310177',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I walk past it every day and still stop to look.');

-- Post: Looking for two people to join a study group. We meet in the library t

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0449a4c5edf8c339593eed13fad7c7789d49eda70074445caed88ff3bf6b6591',
        '2026-12-13 08:30:00.000+0000',
        '49b128fd8b4972597f30a9f0527ca24d729d9a88b9aae4a6babf31130805fafa',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'I''m in! Which days do you usually meet?');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0449a4c5edf8c339593eed13fad7c7789d49eda70074445caed88ff3bf6b6591',
        '2026-12-13 08:30:00.000+0000',
        '49b128fd8b4972597f30a9f0527ca24d729d9a88b9aae4a6babf31130805fafa',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'I''m in! Which days do you usually meet?');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0449a4c5edf8c339593eed13fad7c7789d49eda70074445caed88ff3bf6b6591',
        '2026-12-13 10:01:00.000+0000',
        'e55793ccb49dcb7ea996092816f9fc03c72106989a89b60ef639421fac7e334b',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Count me in as well, if evenings are possible.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0449a4c5edf8c339593eed13fad7c7789d49eda70074445caed88ff3bf6b6591',
        '2026-12-13 10:01:00.000+0000',
        'e55793ccb49dcb7ea996092816f9fc03c72106989a89b60ef639421fac7e334b',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Count me in as well, if evenings are possible.');

-- Post: Whats your favourite quiet place to study in Veliko Tarnovo? The libr

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '2026-12-14 13:10:00.000+0000',
        '002bd5962408f39f274ef7e9871464ff2649010f8efe3338567116ea0be14211',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'A small cafe on a side street works for me, as long as I go before noon.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '2026-12-14 13:10:00.000+0000',
        '002bd5962408f39f274ef7e9871464ff2649010f8efe3338567116ea0be14211',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'A small cafe on a side street works for me, as long as I go before noon.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '2026-12-14 14:41:00.000+0000',
        '8619b81f04722a7c973fcd4132af319ed4f43cfe10dbb0c4d5a38b758f0ee673',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'I prefer studying at home with headphones on.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '2026-12-14 14:41:00.000+0000',
        '8619b81f04722a7c973fcd4132af319ed4f43cfe10dbb0c4d5a38b758f0ee673',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'I prefer studying at home with headphones on.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '2026-12-14 17:59:00.000+0000',
        'a4da3edf3a934eb964f7a17f55e25d0409db8dad8420cdd10d1575262a0cc6fb',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Try the library right after it opens. There are always free seats.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('458698fed0690f7a79e6410bb932ff66e4b38b0c2d4f4bf56a073d082d6175af',
        '2026-12-14 17:59:00.000+0000',
        'a4da3edf3a934eb964f7a17f55e25d0409db8dad8420cdd10d1575262a0cc6fb',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Try the library right after it opens. There are always free seats.');

-- Post: Reminder to check the exam schedule early this time. Last semester I f

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4ef34767860fa50bc657f8cd2efd5d9f95e8e9a9cf61bfd9779b3a980e896d25',
        '2026-12-15 18:19:00.000+0000',
        '4da3284573f52c802d67cf7a7d7582e4c47ba6ca9d9f59bd680bc4d405631d86',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'The same thing happened to me last year. Now I check the evening before and again in the morning.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4ef34767860fa50bc657f8cd2efd5d9f95e8e9a9cf61bfd9779b3a980e896d25',
        '2026-12-15 18:19:00.000+0000',
        '4da3284573f52c802d67cf7a7d7582e4c47ba6ca9d9f59bd680bc4d405631d86',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'The same thing happened to me last year. Now I check the evening before and again in the morning.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4ef34767860fa50bc657f8cd2efd5d9f95e8e9a9cf61bfd9779b3a980e896d25',
        '2026-12-15 19:50:00.000+0000',
        '782e67a23d122f9821ed1f2717d2db207b795b921f87e6af22c29ba374abfdcd',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Thanks for the reminder, I hadn''t looked at it yet!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4ef34767860fa50bc657f8cd2efd5d9f95e8e9a9cf61bfd9779b3a980e896d25',
        '2026-12-15 19:50:00.000+0000',
        '782e67a23d122f9821ed1f2717d2db207b795b921f87e6af22c29ba374abfdcd',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Thanks for the reminder, I hadn''t looked at it yet!');

-- Post: Is anyone else commuting from another city for part-time classes? It w

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '2026-12-16 09:01:00.000+0000',
        '772fd07afffd08ca3fd99e89622c7faa7d01eb1eee167aa4b18bd77d1af8013f',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'I travel from Plovdiv for the weekend classes. Sharing a car would be great.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '2026-12-16 09:01:00.000+0000',
        '772fd07afffd08ca3fd99e89622c7faa7d01eb1eee167aa4b18bd77d1af8013f',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'I travel from Plovdiv for the weekend classes. Sharing a car would be great.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '2026-12-16 10:32:00.000+0000',
        'fe467e8929742e304b89a75fb48c6b822e6b041be0d13e63dd93636f80e43a5d',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'I usually take the bus and use the time to read.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '2026-12-16 10:32:00.000+0000',
        'fe467e8929742e304b89a75fb48c6b822e6b041be0d13e63dd93636f80e43a5d',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'I usually take the bus and use the time to read.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '2026-12-16 13:50:00.000+0000',
        '2507cfb6dfd27743a41bec450f5506f5c0fb10c3f749077c569cf436c4bec93d',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Let''s make a list of who travels from where.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('44d9b7b6931585dc1d6e597f6aea9fb540ff0da2472621bd0148597bf9cb892f',
        '2026-12-16 13:50:00.000+0000',
        '2507cfb6dfd27743a41bec450f5506f5c0fb10c3f749077c569cf436c4bec93d',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Let''s make a list of who travels from where.');

-- Post: I just handed in my last course project for the semester. Good luck to

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('797134e3c76ad378ad63d798085cf9360210213325f3f23ae21d86462c5d92dc',
        '2026-12-17 13:18:00.000+0000',
        '31cfa9f1df54d7ebe85960d51f3bfe264163cca2cb631c524dd91b1d693bbf85',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Congratulations! I still have two projects left.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('797134e3c76ad378ad63d798085cf9360210213325f3f23ae21d86462c5d92dc',
        '2026-12-17 13:18:00.000+0000',
        '31cfa9f1df54d7ebe85960d51f3bfe264163cca2cb631c524dd91b1d693bbf85',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Congratulations! I still have two projects left.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('797134e3c76ad378ad63d798085cf9360210213325f3f23ae21d86462c5d92dc',
        '2026-12-17 14:49:00.000+0000',
        'a4f7a3fda9354228bb8407f20d95d63773644d8739eb23a08d68d5a9d0e57435',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Well done! Enjoy the free time.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('797134e3c76ad378ad63d798085cf9360210213325f3f23ae21d86462c5d92dc',
        '2026-12-17 14:49:00.000+0000',
        'a4f7a3fda9354228bb8407f20d95d63773644d8739eb23a08d68d5a9d0e57435',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Well done! Enjoy the free time.');

-- Post: Has anyone here taken part in Erasmus? Im thinking about applying and

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '2026-12-18 18:50:00.000+0000',
        '19bb5d518bfcb807b8481d825d70ccdd2ade56cca754b41a43cb367fec1d5024',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I haven''t been, but a friend of mine went and said it was the best semester of the whole degree.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '2026-12-18 18:50:00.000+0000',
        '19bb5d518bfcb807b8481d825d70ccdd2ade56cca754b41a43cb367fec1d5024',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I haven''t been, but a friend of mine went and said it was the best semester of the whole degree.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '2026-12-18 20:21:00.000+0000',
        'eabeda87aa0a4161f196f769c2e155b94c7882feda71ebd651a36dcd4be07730',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Start with the documents early. They take longer than you''d expect.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '2026-12-18 20:21:00.000+0000',
        'eabeda87aa0a4161f196f769c2e155b94c7882feda71ebd651a36dcd4be07730',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Start with the documents early. They take longer than you''d expect.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '2026-12-18 23:39:00.000+0000',
        'ef9116b565211b4117f1c1ff011b8d135707bb052c4ff5685685f365b6e8c99a',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'I''m thinking about applying too. Let''s compare options!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('c1c918bedb8f1886c4867fafa2bee7f7ff57aa2d068b857c575b96f7aa3606a5',
        '2026-12-18 23:39:00.000+0000',
        'ef9116b565211b4117f1c1ff011b8d135707bb052c4ff5685685f365b6e8c99a',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'I''m thinking about applying too. Let''s compare options!');

-- Post: Selling a few textbooks from first and second year in very good condit

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('af7e4c243409645c7725374d73240b283d1994086675629ff6d9be5d910c0218',
        '2026-12-19 08:09:00.000+0000',
        'b0b81b13eb6d90dc81bd9d34a52bb99401f18a8be751a48c7a9b2d24b667af17',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'I''m interested! Please send me the list.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('af7e4c243409645c7725374d73240b283d1994086675629ff6d9be5d910c0218',
        '2026-12-19 08:09:00.000+0000',
        'b0b81b13eb6d90dc81bd9d34a52bb99401f18a8be751a48c7a9b2d24b667af17',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'I''m interested! Please send me the list.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('af7e4c243409645c7725374d73240b283d1994086675629ff6d9be5d910c0218',
        '2026-12-19 09:40:00.000+0000',
        'cb03df73f80302d751b2f37f354848f356850abc948f559ceffd7f9a6a7acd98',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Do you have anything on databases?');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('af7e4c243409645c7725374d73240b283d1994086675629ff6d9be5d910c0218',
        '2026-12-19 09:40:00.000+0000',
        'cb03df73f80302d751b2f37f354848f356850abc948f559ceffd7f9a6a7acd98',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Do you have anything on databases?');

-- Post: Can anyone recommend a good place for lunch near the university? Im g

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '2026-12-20 13:49:00.000+0000',
        'f52b30d43739e024202d8b75a48057d2112e718994396d9d33042cd653768e91',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'The place around the corner has a good lunch menu and quick service.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '2026-12-20 13:49:00.000+0000',
        'f52b30d43739e024202d8b75a48057d2112e718994396d9d33042cd653768e91',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'The place around the corner has a good lunch menu and quick service.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '2026-12-20 15:20:00.000+0000',
        '64055a4e523fb644b15c2053b23b763b4770b2afab7b6f833432b7cb6c8b8cb8',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I bring food from home. Cheaper and no queue!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '2026-12-20 15:20:00.000+0000',
        '64055a4e523fb644b15c2053b23b763b4770b2afab7b6f833432b7cb6c8b8cb8',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I bring food from home. Cheaper and no queue!');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '2026-12-20 18:38:00.000+0000',
        '95936c9d62018f6e2a60efd92c53176e0582b856bd01eeb24968be286cc416b2',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Follow the crowd at noon, students always know the best spots.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('3bcfdcb49b5fcbfa657caac8a7c4b80a2139268fd7cbc11500b51b595e0eb9f6',
        '2026-12-20 18:38:00.000+0000',
        '95936c9d62018f6e2a60efd92c53176e0582b856bd01eeb24968be286cc416b2',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Follow the crowd at noon, students always know the best spots.');

-- Post: Formal languages and automata finally started to make sense once I dre

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0e0468ddd7e1a71016008a02526c4aed94bae61d56ef2087c438a57b7ba46c19',
        '2026-12-21 17:58:00.000+0000',
        '56a99dcb0c6141c9ccdeae362e78b35f436e94306689c1c16c20e1f74e0a84e7',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Drawing them helped me too. Converting an NFA to a DFA only clicked on paper.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0e0468ddd7e1a71016008a02526c4aed94bae61d56ef2087c438a57b7ba46c19',
        '2026-12-21 17:58:00.000+0000',
        '56a99dcb0c6141c9ccdeae362e78b35f436e94306689c1c16c20e1f74e0a84e7',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Drawing them helped me too. Converting an NFA to a DFA only clicked on paper.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0e0468ddd7e1a71016008a02526c4aed94bae61d56ef2087c438a57b7ba46c19',
        '2026-12-21 19:29:00.000+0000',
        'b33c561533ad503ae4f361cadfdfd6123f6772be63ec45b2876e3691894bafe8',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Good tip, I''ll try it before the exam.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0e0468ddd7e1a71016008a02526c4aed94bae61d56ef2087c438a57b7ba46c19',
        '2026-12-21 19:29:00.000+0000',
        'b33c561533ad503ae4f361cadfdfd6123f6772be63ec45b2876e3691894bafe8',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Good tip, I''ll try it before the exam.');

-- Post: Happy holidays to all VTU students! Get some rest, spend time with you

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '2026-12-22 08:40:00.000+0000',
        '0d9d4999040c611cf2497ecab3a5327c342fc1cedef0f519950cb33392519a05',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Happy holidays! See you all in January.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '2026-12-22 08:40:00.000+0000',
        '0d9d4999040c611cf2497ecab3a5327c342fc1cedef0f519950cb33392519a05',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Happy holidays! See you all in January.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '2026-12-22 10:11:00.000+0000',
        '75063b3318202aa7e0e802a8358bb3a8b1cda6fcb13350e62cf42326aa63a0e2',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Thank you, the same to you and your family!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '2026-12-22 10:11:00.000+0000',
        '75063b3318202aa7e0e802a8358bb3a8b1cda6fcb13350e62cf42326aa63a0e2',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Thank you, the same to you and your family!');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '2026-12-22 13:29:00.000+0000',
        '1b8ec4692e0cf9b4c6a092024e00eeaeecb54735d46aec60fd7c1809049490b5',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Rest first, exams later. Happy holidays, everyone!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('0781883d73b55bc9587d7c97cc42883a114fa1806ae7c51f12b8145a78cf4b1e',
        '2026-12-22 13:29:00.000+0000',
        '1b8ec4692e0cf9b4c6a092024e00eeaeecb54735d46aec60fd7c1809049490b5',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Rest first, exams later. Happy holidays, everyone!');

-- =========================================================
-- Java Developers
-- =========================================================

-- Post: Hello, Java people! Which Java version are you running in production r

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '2026-12-10 13:26:00.000+0000',
        'db9fadc83ba467c684b32c94e6c6aa0a30f6785a4f5ac4b9ac71ecfab2d66f3a',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'We''re on 21 too. The upgrade from 17 was smoother than we expected.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '2026-12-10 13:26:00.000+0000',
        'db9fadc83ba467c684b32c94e6c6aa0a30f6785a4f5ac4b9ac71ecfab2d66f3a',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'We''re on 21 too. The upgrade from 17 was smoother than we expected.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '2026-12-10 14:57:00.000+0000',
        '17331546af69066561f3cb1e92d2d8472b7ea45e2bd7e7ece9f9afd2ce032fb7',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Still on 17 here, but we plan to move next year.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '2026-12-10 14:57:00.000+0000',
        '17331546af69066561f3cb1e92d2d8472b7ea45e2bd7e7ece9f9afd2ce032fb7',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Still on 17 here, but we plan to move next year.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '2026-12-10 18:15:00.000+0000',
        'f11b3d997dadf3618897f6ec9b0b24b982634b15bd69de41d222cd74a17be8bc',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'One old service is still on 8. Please send help.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('42057bb4fe60359b1f402861f103d4ce079988e49df5dd3123eb7a34b280aae8',
        '2026-12-10 18:15:00.000+0000',
        'f11b3d997dadf3618897f6ec9b0b24b982634b15bd69de41d222cd74a17be8bc',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'One old service is still on 8. Please send help.');

-- Post: Virtual threads made our blocking code a lot simpler. Has anyone else

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d89a58fca6f0ebcf49289551eeae3dfdb516bff981308950c7223fd35e23b993',
        '2026-12-11 18:58:00.000+0000',
        'd5eda2bbeec04afdf2d862e037d17b8c9b28a93bf799cd59987e545da7e2d5a6',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Yes, for a service that mostly waits on HTTP calls. The code is far easier to debug now.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d89a58fca6f0ebcf49289551eeae3dfdb516bff981308950c7223fd35e23b993',
        '2026-12-11 18:58:00.000+0000',
        'd5eda2bbeec04afdf2d862e037d17b8c9b28a93bf799cd59987e545da7e2d5a6',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Yes, for a service that mostly waits on HTTP calls. The code is far easier to debug now.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d89a58fca6f0ebcf49289551eeae3dfdb516bff981308950c7223fd35e23b993',
        '2026-12-11 20:29:00.000+0000',
        '0f60fcf853d9fc111d0aa98f1b708401b948b463661fe8cfce45ac2322548d5e',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Watch your connection pool size. The database quickly becomes the new limit.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d89a58fca6f0ebcf49289551eeae3dfdb516bff981308950c7223fd35e23b993',
        '2026-12-11 20:29:00.000+0000',
        '0f60fcf853d9fc111d0aa98f1b708401b948b463661fe8cfce45ac2322548d5e',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Watch your connection pool size. The database quickly becomes the new limit.');

-- Post: Small reminder: prefer constructor injection over field injection in S

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '2026-12-12 08:17:00.000+0000',
        '3d04a1f4e878b23eea8f9bba29ceeabce9bee7e3a9d5c300802648fa8f4374ed',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Agreed. With a single constructor you don''t even need @Autowired.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '2026-12-12 08:17:00.000+0000',
        '3d04a1f4e878b23eea8f9bba29ceeabce9bee7e3a9d5c300802648fa8f4374ed',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Agreed. With a single constructor you don''t even need @Autowired.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '2026-12-12 09:48:00.000+0000',
        'e0181ac675f55e6a7aa287fd2a9d472d8b159333dc1abbb46b49bbec30d94fca',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'And your fields can be final, which is a big plus.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '2026-12-12 09:48:00.000+0000',
        'e0181ac675f55e6a7aa287fd2a9d472d8b159333dc1abbb46b49bbec30d94fca',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'And your fields can be final, which is a big plus.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '2026-12-12 13:06:00.000+0000',
        '9519dbebc8af2b5dccdf6b822defdfb06416ead782ada09060f09a98cde1a713',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'It also makes it obvious when a class has too many dependencies.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('afea6d16b7d20d97801cc8483be44ef002156b0f6c331be0be094d7610faef09',
        '2026-12-12 13:06:00.000+0000',
        '9519dbebc8af2b5dccdf6b822defdfb06416ead782ada09060f09a98cde1a713',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'It also makes it obvious when a class has too many dependencies.');

-- Post: I spent three hours on a LazyInitializationException today. The fix wa

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9320457facef847686f973db2fe2f62648f95ced55fb0e453df8ebcb3f386249',
        '2026-12-13 13:57:00.000+0000',
        '05047e2f3a62a8a5b3294fc085a248fc75401c6d5b6fdaf40647a50e2a07a91f',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'We''ve all been there. An entity graph is another nice way to solve it.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9320457facef847686f973db2fe2f62648f95ced55fb0e453df8ebcb3f386249',
        '2026-12-13 13:57:00.000+0000',
        '05047e2f3a62a8a5b3294fc085a248fc75401c6d5b6fdaf40647a50e2a07a91f',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'We''ve all been there. An entity graph is another nice way to solve it.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9320457facef847686f973db2fe2f62648f95ced55fb0e453df8ebcb3f386249',
        '2026-12-13 15:28:00.000+0000',
        '35ecc727a117bef2f4e51da3b2eda15f85dbda419415b64ad0a30aeae6d544e8',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'At least you didn''t just switch everything to EAGER!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9320457facef847686f973db2fe2f62648f95ced55fb0e453df8ebcb3f386249',
        '2026-12-13 15:28:00.000+0000',
        '35ecc727a117bef2f4e51da3b2eda15f85dbda419415b64ad0a30aeae6d544e8',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'At least you didn''t just switch everything to EAGER!');

-- Post: What do you use for integration tests? Testcontainers has been a great

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '2026-12-14 18:06:00.000+0000',
        '8d8ec70b0f73d302712dc19e643d694d278f1c9822376d0a8c5071edcbc3e6a8',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Testcontainers here as well. We stopped using H2 because it behaved differently from the real database.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '2026-12-14 18:06:00.000+0000',
        '8d8ec70b0f73d302712dc19e643d694d278f1c9822376d0a8c5071edcbc3e6a8',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Testcontainers here as well. We stopped using H2 because it behaved differently from the real database.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '2026-12-14 19:37:00.000+0000',
        '30075603ae08d5283595993de2ff17215f29d60a7a83b4e46459bc61e18b01a6',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Same for us. Reusing one container across test classes saved a lot of time.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '2026-12-14 19:37:00.000+0000',
        '30075603ae08d5283595993de2ff17215f29d60a7a83b4e46459bc61e18b01a6',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Same for us. Reusing one container across test classes saved a lot of time.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '2026-12-14 22:55:00.000+0000',
        'a03f81dd36e578e6512c08f97582560904b965f7fb8654457a9a97179849cc65',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'We combine it with WireMock for the external APIs.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('cf5603872169683c4886bb014a1d950fe3a270f6d6e606047142e2e965f0814f',
        '2026-12-14 22:55:00.000+0000',
        'a03f81dd36e578e6512c08f97582560904b965f7fb8654457a9a97179849cc65',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'We combine it with WireMock for the external APIs.');

-- Post: Records are perfect for DTOs. Less boilerplate, immutable by default a

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('60dafa85deeb720ef2572ee2cfe34b169de0b9a9b0ad7aae8882b8e730d7a0c5',
        '2026-12-15 08:48:00.000+0000',
        '10a7ed65f947e78418b5178093c81a586827417ed04ddec8a15ccfe9b63d6236',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'We moved all our DTOs to records and deleted a lot of Lombok annotations.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('60dafa85deeb720ef2572ee2cfe34b169de0b9a9b0ad7aae8882b8e730d7a0c5',
        '2026-12-15 08:48:00.000+0000',
        '10a7ed65f947e78418b5178093c81a586827417ed04ddec8a15ccfe9b63d6236',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'We moved all our DTOs to records and deleted a lot of Lombok annotations.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('60dafa85deeb720ef2572ee2cfe34b169de0b9a9b0ad7aae8882b8e730d7a0c5',
        '2026-12-15 10:19:00.000+0000',
        'dd8824fde7d7144cda129751b1269b61735978111bf9ba970cf273399c4d8c3f',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Just don''t use them as JPA entities. That doesn''t work well.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('60dafa85deeb720ef2572ee2cfe34b169de0b9a9b0ad7aae8882b8e730d7a0c5',
        '2026-12-15 10:19:00.000+0000',
        'dd8824fde7d7144cda129751b1269b61735978111bf9ba970cf273399c4d8c3f',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Just don''t use them as JPA entities. That doesn''t work well.');

-- Post: Can someone explain how you handle duplicate messages in Kafka consume

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '2026-12-16 13:05:00.000+0000',
        '56527b965e58091a3fb4be5aa03d955a0eee6cd5174d2bc5a06f07752b1c984a',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'We store the message id in a table with a unique constraint, in the same transaction as the business change.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '2026-12-16 13:05:00.000+0000',
        '56527b965e58091a3fb4be5aa03d955a0eee6cd5174d2bc5a06f07752b1c984a',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'We store the message id in a table with a unique constraint, in the same transaction as the business change.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '2026-12-16 14:36:00.000+0000',
        '8d59aa6bdfa191e531761fa27663590b38c436a2f3753e7aba2c45419d92b8a4',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Making the operation idempotent is even better when it''s possible.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '2026-12-16 14:36:00.000+0000',
        '8d59aa6bdfa191e531761fa27663590b38c436a2f3753e7aba2c45419d92b8a4',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Making the operation idempotent is even better when it''s possible.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '2026-12-16 17:54:00.000+0000',
        '2bc88bd3d51fc9e7dfbb997f929be05ddec560e9b39c3c5a1ad86966a0737ada',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Use a stable business key as the id, not the offset.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1905e872c6c8e7b34378a0c07b820859cfc157b9637d47732fce454c49ea472c',
        '2026-12-16 17:54:00.000+0000',
        '2bc88bd3d51fc9e7dfbb997f929be05ddec560e9b39c3c5a1ad86966a0737ada',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Use a stable business key as the id, not the offset.');

-- Post: If your Spring transaction doesnt roll back, check whether youre thr

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fa38d72afa41aed0bf003b92e66680bcff0e4dabe212b3dbc52b6b875f0c3f80',
        '2026-12-17 18:37:00.000+0000',
        '1f89eeb67c9988fbfeccd15102829675479da7ab6760d168822c75dbdfd54cfd',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'This one surprised me in my first year. The rollbackFor attribute solves it.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fa38d72afa41aed0bf003b92e66680bcff0e4dabe212b3dbc52b6b875f0c3f80',
        '2026-12-17 18:37:00.000+0000',
        '1f89eeb67c9988fbfeccd15102829675479da7ab6760d168822c75dbdfd54cfd',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'This one surprised me in my first year. The rollbackFor attribute solves it.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fa38d72afa41aed0bf003b92e66680bcff0e4dabe212b3dbc52b6b875f0c3f80',
        '2026-12-17 20:08:00.000+0000',
        'a964cfe51ce0aede663ed639f3d6b6ca992ab0e64d36dd0fc9b834740cb6a55f',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Also check that nobody catches the exception inside the method.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fa38d72afa41aed0bf003b92e66680bcff0e4dabe212b3dbc52b6b875f0c3f80',
        '2026-12-17 20:08:00.000+0000',
        'a964cfe51ce0aede663ed639f3d6b6ca992ab0e64d36dd0fc9b834740cb6a55f',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Also check that nobody catches the exception inside the method.');

-- Post: Which book helped you the most as a Java developer? For me it was Effe

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '2026-12-18 07:56:00.000+0000',
        'ddad2c68687b070910a670d46e38bbed1d17996684f87219a90e6b46e3a9262c',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Effective Java for me too. I reread a few items every year.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '2026-12-18 07:56:00.000+0000',
        'ddad2c68687b070910a670d46e38bbed1d17996684f87219a90e6b46e3a9262c',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Effective Java for me too. I reread a few items every year.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '2026-12-18 09:27:00.000+0000',
        '209d3144f4c1650932b9110f30cab36055e45eb8cf82b86eb3678cd7d69b1113',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Java Concurrency in Practice. Older, but the fundamentals still hold.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '2026-12-18 09:27:00.000+0000',
        '209d3144f4c1650932b9110f30cab36055e45eb8cf82b86eb3678cd7d69b1113',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Java Concurrency in Practice. Older, but the fundamentals still hold.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '2026-12-18 12:45:00.000+0000',
        '14090fa2d0be1adfeab4386d78496d1857f682db2cb692794b2e05a9cef993fc',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Clean Code was my first one, although I don''t agree with all of it any more.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e6d15f35e8ac6c6b1e4c2e1c0195d9df446924bd2e5f0df5d7e9b9233e37658d',
        '2026-12-18 12:45:00.000+0000',
        '14090fa2d0be1adfeab4386d78496d1857f682db2cb692794b2e05a9cef993fc',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Clean Code was my first one, although I don''t agree with all of it any more.');

-- Post: Preparing for a Java interview next week. Which topics do you get aske

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('2f18eb806c3a7b8282bf781be35a638331cd4cf1f1acbfcd75a05a272d998a09',
        '2026-12-19 13:36:00.000+0000',
        '278c78876cd7a1e68bf49ab289952ff74c48de06c674477b57def5bf98a111ee',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'I was asked about HashMap internals and equals and hashCode almost every time.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('2f18eb806c3a7b8282bf781be35a638331cd4cf1f1acbfcd75a05a272d998a09',
        '2026-12-19 13:36:00.000+0000',
        '278c78876cd7a1e68bf49ab289952ff74c48de06c674477b57def5bf98a111ee',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'I was asked about HashMap internals and equals and hashCode almost every time.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('2f18eb806c3a7b8282bf781be35a638331cd4cf1f1acbfcd75a05a272d998a09',
        '2026-12-19 15:07:00.000+0000',
        '282da4fe054376da36aa7049c1dd1e40a7dd037f9b388dc6dda18da1222243a1',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Review transactions and the bean lifecycle too. Good luck!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('2f18eb806c3a7b8282bf781be35a638331cd4cf1f1acbfcd75a05a272d998a09',
        '2026-12-19 15:07:00.000+0000',
        '282da4fe054376da36aa7049c1dd1e40a7dd037f9b388dc6dda18da1222243a1',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'Review transactions and the bean lifecycle too. Good luck!');

-- Post: Tip of the day: calling a @Transactional method from another method in

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '2026-12-20 18:45:00.000+0000',
        '2625865952b0746ef98d7748e338f0091a3665f7c42b13347a9828ff14e9d51b',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'The same applies to @Async and @Cacheable.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '2026-12-20 18:45:00.000+0000',
        '2625865952b0746ef98d7748e338f0091a3665f7c42b13347a9828ff14e9d51b',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'The same applies to @Async and @Cacheable.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '2026-12-20 20:16:00.000+0000',
        '8e197a2a8199e40b8eda2e08b4c382ff09edfb96f7e524d0da1eb35efa0851de',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I moved the method to a separate bean and it worked straight away.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '2026-12-20 20:16:00.000+0000',
        '8e197a2a8199e40b8eda2e08b4c382ff09edfb96f7e524d0da1eb35efa0851de',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I moved the method to a separate bean and it worked straight away.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '2026-12-20 23:34:00.000+0000',
        '1023dde4a8afdacb890f61def5a307c14009316ab04cc0bfd9f99e5f6451bddd',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Great tip. This should be the first thing to check when a transaction is missing.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('4a705f41ae6022b730a31e3c760f3aaa531ab5593d7bd2f612360b27fbe1de25',
        '2026-12-20 23:34:00.000+0000',
        '1023dde4a8afdacb890f61def5a307c14009316ab04cc0bfd9f99e5f6451bddd',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Great tip. This should be the first thing to check when a transaction is missing.');

-- Post: We split our monolith into microservices last year. Honest opinion: st

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a2308d39932aebc8dfa90a5b33c64ed2549c4e49e8d5d3fb1c47462fb4b0a963',
        '2026-12-21 08:27:00.000+0000',
        '2a7dbad02b68075d3a61f27872630d0827e749b330f0e5702461dc85790157b0',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Completely agree. We started with too many and ended up merging some of them.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a2308d39932aebc8dfa90a5b33c64ed2549c4e49e8d5d3fb1c47462fb4b0a963',
        '2026-12-21 08:27:00.000+0000',
        '2a7dbad02b68075d3a61f27872630d0827e749b330f0e5702461dc85790157b0',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Completely agree. We started with too many and ended up merging some of them.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a2308d39932aebc8dfa90a5b33c64ed2549c4e49e8d5d3fb1c47462fb4b0a963',
        '2026-12-21 09:58:00.000+0000',
        '22c2607bd5e7a705c52c2183b08f07fbcf80469047ddc3ab5da27f33c2334df4',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'Good monitoring and tracing should come first, before the split.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('a2308d39932aebc8dfa90a5b33c64ed2549c4e49e8d5d3fb1c47462fb4b0a963',
        '2026-12-21 09:58:00.000+0000',
        '22c2607bd5e7a705c52c2183b08f07fbcf80469047ddc3ab5da27f33c2334df4',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'Good monitoring and tracing should come first, before the split.');

-- Post: Has anyone modelled a social feed in Cassandra? Im using one table pe

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        '2026-12-22 14:07:00.000+0000',
        'cacd8bf55dc49ed3614d6002e71938b864c3c203b4036a73760b668367d6b46e',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'One table per query is the way to go. Duplicated data is normal in Cassandra.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        '2026-12-22 14:07:00.000+0000',
        'cacd8bf55dc49ed3614d6002e71938b864c3c203b4036a73760b668367d6b46e',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'One table per query is the way to go. Duplicated data is normal in Cassandra.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        '2026-12-22 15:38:00.000+0000',
        '998f9fb4d10a9317b1749dd7989639483fa8a09143614cf69c4eadbf82b151db',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'Keep an eye on partition size for very active users.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        '2026-12-22 15:38:00.000+0000',
        '998f9fb4d10a9317b1749dd7989639483fa8a09143614cf69c4eadbf82b151db',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'Keep an eye on partition size for very active users.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        '2026-12-22 18:56:00.000+0000',
        '71607bb3062422eb8737b3ab1d564a73bf56f34f6b768ac579821e8f5ca03d2d',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'We write to each follower''s feed when a post is created. Reads are very fast that way.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('d695f4fea965df6c65633b21f7cc4c7fac0dff95f347a2151aed49c4172959a3',
        '2026-12-22 18:56:00.000+0000',
        '71607bb3062422eb8737b3ab1d564a73bf56f34f6b768ac579821e8f5ca03d2d',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'We write to each follower''s feed when a post is created. Reads are very fast that way.');

-- =========================================================
-- Master Thesis Projects
-- =========================================================

-- Post: Welcome, everyone! Tell us the topic of your master thesis and how far

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '2026-12-10 18:45:00.000+0000',
        'd04a7d2371830aba82b83c69d1cec09642901de903e63336bc1c9f027f5ab5f3',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Mine is about microservices in web applications. The practical part is almost ready.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '2026-12-10 18:45:00.000+0000',
        'd04a7d2371830aba82b83c69d1cec09642901de903e63336bc1c9f027f5ab5f3',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Mine is about microservices in web applications. The practical part is almost ready.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '2026-12-10 20:16:00.000+0000',
        'ea744c196e7357b9106f4920952d7d480ae1f90ea5d3a78dc4e09b11b981b7e4',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I''m still at the literature review, but the topic is approved.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '2026-12-10 20:16:00.000+0000',
        'ea744c196e7357b9106f4920952d7d480ae1f90ea5d3a78dc4e09b11b981b7e4',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I''m still at the literature review, but the topic is approved.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '2026-12-10 23:34:00.000+0000',
        'b02f09dcccc63f6492e96a1b1f9d6d865fe727e1dc528882ac9503169454c31c',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Just starting. Reading everyone''s topics here is really motivating!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('8c272e2c5f637fbe38845de922944364b44b975d87460102a293cfdc435085be',
        '2026-12-10 23:34:00.000+0000',
        'b02f09dcccc63f6492e96a1b1f9d6d865fe727e1dc528882ac9503169454c31c',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'Just starting. Reading everyone''s topics here is really motivating!');

-- Post: How did you choose your thesis topic? I have three ideas and cant dec

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('80b91daecf60d4691e441b18ab903c18b248f20caabe89c192a0a89e746e35d6',
        '2026-12-11 08:27:00.000+0000',
        'df82da47c591faf8c4e199c1913dd6b3c3731ad795c4cf1835144874991dcefb',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'Choose the one where you can start the practical part immediately.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('80b91daecf60d4691e441b18ab903c18b248f20caabe89c192a0a89e746e35d6',
        '2026-12-11 08:27:00.000+0000',
        'df82da47c591faf8c4e199c1913dd6b3c3731ad795c4cf1835144874991dcefb',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'Choose the one where you can start the practical part immediately.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('80b91daecf60d4691e441b18ab903c18b248f20caabe89c192a0a89e746e35d6',
        '2026-12-11 09:58:00.000+0000',
        '41cd8d6d46fbb16dfbbfa6ba664e2ed74500ced8efe4541bb6b827510eedf676',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Ask your supervisor which one has enough sources. That made the decision for me.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('80b91daecf60d4691e441b18ab903c18b248f20caabe89c192a0a89e746e35d6',
        '2026-12-11 09:58:00.000+0000',
        '41cd8d6d46fbb16dfbbfa6ba664e2ed74500ced8efe4541bb6b827510eedf676',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Ask your supervisor which one has enough sources. That made the decision for me.');

-- Post: My advice after finishing the first chapter: write down every source a

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '2026-12-12 13:44:00.000+0000',
        'd89de0f505434b903a722730b7add1c33ed0ea8aad3433a3f6114209cd8e66a2',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'So true. I use Zotero and it saves me hours.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '2026-12-12 13:44:00.000+0000',
        'd89de0f505434b903a722730b7add1c33ed0ea8aad3433a3f6114209cd8e66a2',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'So true. I use Zotero and it saves me hours.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '2026-12-12 15:15:00.000+0000',
        'bc76eb88a66383853a4c94f5057cee589b1dd4a2a2f919644e7fd900de032def',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I learned this the hard way with my bachelor''s thesis.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '2026-12-12 15:15:00.000+0000',
        'bc76eb88a66383853a4c94f5057cee589b1dd4a2a2f919644e7fd900de032def',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I learned this the hard way with my bachelor''s thesis.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '2026-12-12 18:33:00.000+0000',
        'd776300480fd697050099de8df217912fb5c2fe658557250e3436477bbbb9995',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Write down the page numbers too, not only the title.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('612e9eaaa33f4b413cfe7b30a746d1ee5ba9562be00901e51acc303577bc14c7',
        '2026-12-12 18:33:00.000+0000',
        'd776300480fd697050099de8df217912fb5c2fe658557250e3436477bbbb9995',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Write down the page numbers too, not only the title.');

-- Post: Looking for people willing to test the prototype from my thesis. It ta

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('07906b9988ad416d3b6494337d6b35559b3f350a029efdfad8f9be9e39fca5a8',
        '2026-12-13 18:16:00.000+0000',
        '7c63a705abf0706f22f12012fdc91b23e880ee6ef1d6e58f35ed472d841547d3',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Happy to help! Send me the link.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('07906b9988ad416d3b6494337d6b35559b3f350a029efdfad8f9be9e39fca5a8',
        '2026-12-13 18:16:00.000+0000',
        '7c63a705abf0706f22f12012fdc91b23e880ee6ef1d6e58f35ed472d841547d3',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'Happy to help! Send me the link.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('07906b9988ad416d3b6494337d6b35559b3f350a029efdfad8f9be9e39fca5a8',
        '2026-12-13 19:47:00.000+0000',
        '8db001fa5269c580e3bb7c9cefe34bab3c101de481f72f9565c2781dea7383ac',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'I can test it this weekend. Is there a short questionnaire afterwards?');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('07906b9988ad416d3b6494337d6b35559b3f350a029efdfad8f9be9e39fca5a8',
        '2026-12-13 19:47:00.000+0000',
        '8db001fa5269c580e3bb7c9cefe34bab3c101de481f72f9565c2781dea7383ac',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        'I can test it this weekend. Is there a short questionnaire afterwards?');

-- Post: How many pages is your literature review? Mine keeps growing and Im n

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '2026-12-14 08:35:00.000+0000',
        '2b0cd89c733ac42d889090980add42c93dd3d53a5ad6ad0a1ebf66c0dd15bba3',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Mine is about 20 pages. My supervisor said that quality matters more than length.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '2026-12-14 08:35:00.000+0000',
        '2b0cd89c733ac42d889090980add42c93dd3d53a5ad6ad0a1ebf66c0dd15bba3',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Mine is about 20 pages. My supervisor said that quality matters more than length.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '2026-12-14 10:06:00.000+0000',
        'd30c013d910588c99fe453b5c084c0ee96cb8c8c4b7f822c3be3e0bd8499426b',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Stop when new papers no longer tell you anything new.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '2026-12-14 10:06:00.000+0000',
        'd30c013d910588c99fe453b5c084c0ee96cb8c8c4b7f822c3be3e0bd8499426b',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Stop when new papers no longer tell you anything new.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '2026-12-14 13:24:00.000+0000',
        'c7a1456293567cbb8ac75a17de847d4fd3f2f24d63d073343ebefd4f0f18c0f8',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Check the requirements of your department first. Some give a recommended range.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('920220fbbc426225fbf458d17404803ae50a52fd8c4482065ab4be9df331efe1',
        '2026-12-14 13:24:00.000+0000',
        'c7a1456293567cbb8ac75a17de847d4fd3f2f24d63d073343ebefd4f0f18c0f8',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Check the requirements of your department first. Some give a recommended range.');

-- Post: Had a meeting with my supervisor today and got really useful feedback.

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('b47bbac7df68cf30e61f1375b506029a8f8fd0d14d585d6addc8e2f83e1e638f',
        '2026-12-15 13:15:00.000+0000',
        '3cfe2e42834b8518cf15293b5a7458e59b7c4042c97a3247bd9b9a1ccbbc93e5',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Good advice. I waited too long and had to rewrite half of a chapter.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('b47bbac7df68cf30e61f1375b506029a8f8fd0d14d585d6addc8e2f83e1e638f',
        '2026-12-15 13:15:00.000+0000',
        '3cfe2e42834b8518cf15293b5a7458e59b7c4042c97a3247bd9b9a1ccbbc93e5',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'Good advice. I waited too long and had to rewrite half of a chapter.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('b47bbac7df68cf30e61f1375b506029a8f8fd0d14d585d6addc8e2f83e1e638f',
        '2026-12-15 14:46:00.000+0000',
        'a6511e4b9a82279a1d8624ff7725527fe58c13c11206b8c30d9f87652a442683',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I send mine a few pages every two weeks and it works really well.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('b47bbac7df68cf30e61f1375b506029a8f8fd0d14d585d6addc8e2f83e1e638f',
        '2026-12-15 14:46:00.000+0000',
        'a6511e4b9a82279a1d8624ff7725527fe58c13c11206b8c30d9f87652a442683',
        '771fda51cc819105d8f3ce802fce2a4f33d23054c5a102f19872fad2a3208551',
        'I send mine a few pages every two weeks and it works really well.');

-- Post: Is anyone writing their thesis in LaTeX? Im wondering if its worth s

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '2026-12-16 18:24:00.000+0000',
        '84ca5f129bb80493194b7e9033d102561f07e4ddcc52d25479bfc0190f4532ed',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'I switched halfway and it took me a weekend. Worth it for the references and formulas.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '2026-12-16 18:24:00.000+0000',
        '84ca5f129bb80493194b7e9033d102561f07e4ddcc52d25479bfc0190f4532ed',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'I switched halfway and it took me a weekend. Worth it for the references and formulas.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '2026-12-16 19:55:00.000+0000',
        '91c413cfe2201bd2f0cc11250616119284d6043d3f534db9247fdc38c0b35226',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'If Word works for you, stay with it. The content is what counts.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '2026-12-16 19:55:00.000+0000',
        '91c413cfe2201bd2f0cc11250616119284d6043d3f534db9247fdc38c0b35226',
        'c5f825c26e2edad6bedd8c23b5da3006638793c4a38faaa6bd49cfbe4ab6dd85',
        'If Word works for you, stay with it. The content is what counts.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '2026-12-16 23:13:00.000+0000',
        'c7b3c6c420b6a7fb1818e34f2eeb35069468489e6a230de9d57b7430aeab6ee7',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Check whether your faculty requires a Word template before you decide.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('11f9b190e36f5e363c5db499314cc375e0eb3e20213770653d02767382b73d48',
        '2026-12-16 23:13:00.000+0000',
        'c7b3c6c420b6a7fb1818e34f2eeb35069468489e6a230de9d57b7430aeab6ee7',
        '519ba91a5a5b4afb9dc66f8805ce8c442b6576316c19c6896af2fa9bda6aff71',
        'Check whether your faculty requires a Word template before you decide.');

-- Post: Im comparing monolithic and microservice architectures in my thesis.

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fed09b989a002ac0582420fbd50ece2b98041299a2ad476f53abde20f31b8b06',
        '2026-12-17 08:06:00.000+0000',
        '455c4ca1e8ca0446d18cff4b9ab0c12a3ae24cdf3311f60d3fb38f75bceeac88',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Look at the work of Martin Fowler and Sam Newman as a starting point.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fed09b989a002ac0582420fbd50ece2b98041299a2ad476f53abde20f31b8b06',
        '2026-12-17 08:06:00.000+0000',
        '455c4ca1e8ca0446d18cff4b9ab0c12a3ae24cdf3311f60d3fb38f75bceeac88',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Look at the work of Martin Fowler and Sam Newman as a starting point.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fed09b989a002ac0582420fbd50ece2b98041299a2ad476f53abde20f31b8b06',
        '2026-12-17 09:37:00.000+0000',
        '4d2c4b6cdbd22ceb44bfb4691933dbc08c969e15a928f706e3140a6b1cda2c26',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Interesting topic! Are you measuring performance as well?');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('fed09b989a002ac0582420fbd50ece2b98041299a2ad476f53abde20f31b8b06',
        '2026-12-17 09:37:00.000+0000',
        '4d2c4b6cdbd22ceb44bfb4691933dbc08c969e15a928f706e3140a6b1cda2c26',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'Interesting topic! Are you measuring performance as well?');

-- Post: Setting a goal of 300 words a day has worked much better for me than t

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        '2026-12-18 13:23:00.000+0000',
        '62634b622bd0d0766e235a5e53ab86d67963c2cdc7603d8f199002903889060c',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'I do the same, but with 30 minutes a day instead of a word count.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        '2026-12-18 13:23:00.000+0000',
        '62634b622bd0d0766e235a5e53ab86d67963c2cdc7603d8f199002903889060c',
        '788176f5bb7f654863c2f3aa6bfaa8b49f54d0288019e9d846f772467984b627',
        'I do the same, but with 30 minutes a day instead of a word count.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        '2026-12-18 14:54:00.000+0000',
        '11af73e7734f94db52dc0cc8f3ebe8eaf771f8f2e703c857b13cb9ad68e28293',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        '300 words a day is a full chapter in a month. Great approach!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        '2026-12-18 14:54:00.000+0000',
        '11af73e7734f94db52dc0cc8f3ebe8eaf771f8f2e703c857b13cb9ad68e28293',
        'a4fe133a6f4bc82ab1e102ba5bdc6aaa66b3e69bbfd6e64ac30ebf7708e8bff6',
        '300 words a day is a full chapter in a month. Great approach!');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        '2026-12-18 18:12:00.000+0000',
        'e1786895d4913e3ad13b6f5d85830ee152525d01dd141d48db4b4c7cc154bffc',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Starting tomorrow. Thank you for the motivation!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('ac21515b4b24f13953885972f570b7a9d993c902cd51c6ef5f138fea5366ab2a',
        '2026-12-18 18:12:00.000+0000',
        'e1786895d4913e3ad13b6f5d85830ee152525d01dd141d48db4b4c7cc154bffc',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Starting tomorrow. Thank you for the motivation!');

-- Post: What tools do you use for diagrams? I need clear architecture and sequ

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9991acf32fb3ccced82c3e97ffa60ec344a2775fc219dab98b0d4fa249bf22a3',
        '2026-12-19 18:55:00.000+0000',
        '190b49b5a22ba61962304ec55cce0087558982cd3fe0c65ab6bafc0c7627a59e',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'I use draw.io for architecture and PlantUML for sequence diagrams.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9991acf32fb3ccced82c3e97ffa60ec344a2775fc219dab98b0d4fa249bf22a3',
        '2026-12-19 18:55:00.000+0000',
        '190b49b5a22ba61962304ec55cce0087558982cd3fe0c65ab6bafc0c7627a59e',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'I use draw.io for architecture and PlantUML for sequence diagrams.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9991acf32fb3ccced82c3e97ffa60ec344a2775fc219dab98b0d4fa249bf22a3',
        '2026-12-19 20:26:00.000+0000',
        'ccbfaf39d876beeacb608ccffb8a2515ccc11f04419158a5906fc1ca86210495',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'PlantUML is great because you can keep the diagrams in Git with your code.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('9991acf32fb3ccced82c3e97ffa60ec344a2775fc219dab98b0d4fa249bf22a3',
        '2026-12-19 20:26:00.000+0000',
        'ccbfaf39d876beeacb608ccffb8a2515ccc11f04419158a5906fc1ca86210495',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'PlantUML is great because you can keep the diagrams in Git with your code.');

-- Post: Back up your thesis in at least two places. My laptop stopped working

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        '2026-12-20 08:14:00.000+0000',
        '030059e5f3a23bb5db7fc65dea4a76594f90111722b382e4eb8fe15fc490e56c',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'That''s scary. I''m making a second copy right now!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        '2026-12-20 08:14:00.000+0000',
        '030059e5f3a23bb5db7fc65dea4a76594f90111722b382e4eb8fe15fc490e56c',
        'aad12f3aa20775b329a00d0f0ccba97dafbc72fd925163e2e26f5ee91ec6b2cd',
        'That''s scary. I''m making a second copy right now!');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        '2026-12-20 09:45:00.000+0000',
        '9d083bb42489f785a4b4543e2815a037458200269c8c1b22913e5efe12f4372b',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I keep mine in a private Git repository, so I have the full history as well.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        '2026-12-20 09:45:00.000+0000',
        '9d083bb42489f785a4b4543e2815a037458200269c8c1b22913e5efe12f4372b',
        '429e71a7f1773bf2619c4c54ca4a7c67ab949efc7fffc1097a9629e8dff3528b',
        'I keep mine in a private Git repository, so I have the full history as well.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        '2026-12-20 13:03:00.000+0000',
        'baf239a72aa281da98a4872856adeed6ad7b6d0840b43732def1a4f8c2d0d164',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Glad you didn''t lose anything!');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('1f08b04a14787c57d22741cf87f1c50dea883c54f5ec11579ec08f5f65103669',
        '2026-12-20 13:03:00.000+0000',
        'baf239a72aa281da98a4872856adeed6ad7b6d0840b43732def1a4f8c2d0d164',
        '9b5d4f5c0a71d7fef2c7c9f5f8cb45f4c1d49d6c9d4c9b9e3d6f2b1c4f8e7a91',
        'Glad you didn''t lose anything!');

-- Post: For those who already defended: what kind of questions did the committ

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e2234e831df405b8c330ffccb673912e7736a070a67d9544b86f2ee23ad9fbda',
        '2026-12-21 13:54:00.000+0000',
        '3c66931a52adf9fbaa7f7f2f989a1633bb27fb40eed3412ce3b1a61448aff7af',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Mostly questions about why I chose these technologies and what I would improve.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e2234e831df405b8c330ffccb673912e7736a070a67d9544b86f2ee23ad9fbda',
        '2026-12-21 13:54:00.000+0000',
        '3c66931a52adf9fbaa7f7f2f989a1633bb27fb40eed3412ce3b1a61448aff7af',
        'd52ae056d5830fe0a58a7da85465d6561bb0b9aba01706f010c585810b8fd3c8',
        'Mostly questions about why I chose these technologies and what I would improve.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e2234e831df405b8c330ffccb673912e7736a070a67d9544b86f2ee23ad9fbda',
        '2026-12-21 15:25:00.000+0000',
        '5a9e3f322594e1e7f9b8c69dc4bd73df532418796b9966b78363de336d3eca2f',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'My presentation was about ten minutes. Practise it out loud at least twice.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('e2234e831df405b8c330ffccb673912e7736a070a67d9544b86f2ee23ad9fbda',
        '2026-12-21 15:25:00.000+0000',
        '5a9e3f322594e1e7f9b8c69dc4bd73df532418796b9966b78363de336d3eca2f',
        '8a27182c66548a4dcdc9b0cbf26227defcc076a464faa6b66e9f1c876590c94f',
        'My presentation was about ten minutes. Practise it out loud at least twice.');

-- Post: Just finished the first full draft! Theres still a lot to edit, but i

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        '2026-12-22 18:03:00.000+0000',
        '2b8b586392f2ad1376a50db56242fcbe4c863148309af18cf8024edb25e0182c',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Congratulations! The hardest part is behind you.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        '2026-12-22 18:03:00.000+0000',
        '2b8b586392f2ad1376a50db56242fcbe4c863148309af18cf8024edb25e0182c',
        '31cae906048ac3f9dcd9525d0db54d766ffeca05e3c6f87e92f96306b8122d93',
        'Congratulations! The hardest part is behind you.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        '2026-12-22 19:34:00.000+0000',
        '780eaca8268c84a4dc74990c618566222709a08dbe22e842a9d661d48544e070',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Amazing! Take a day off before you start editing.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        '2026-12-22 19:34:00.000+0000',
        '780eaca8268c84a4dc74990c618566222709a08dbe22e842a9d661d48544e070',
        'f1bc296565b36ec1932fd0b0889fb94f3fc14f56f1141f1327fd4f58cfa6a231',
        'Amazing! Take a day off before you start editing.');

INSERT INTO comments_by_post (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        '2026-12-22 22:52:00.000+0000',
        '16c97da39d8be8ab82f92284a30d73d9f7f1d75eebe4c063d3f60996f0f24360',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Well done! Ask someone else to read it, they''ll notice things you can''t see any more.');

INSERT INTO comments_by_author (post_identity, created_at, comment_identity, author_identity, content)
VALUES ('93a428cf31739a632f5b4f0112205e33f76b09cc430420774f96409a9d2786de',
        '2026-12-22 22:52:00.000+0000',
        '16c97da39d8be8ab82f92284a30d73d9f7f1d75eebe4c063d3f60996f0f24360',
        '991f49289c5745bbeba353af157a40c48edfed061ead6d417160d9b89a54baa6',
        'Well done! Ask someone else to read it, they''ll notice things you can''t see any more.');



