/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80039 (8.0.39)
 Source Host           : localhost:3306
 Source Schema         : easylive

 Target Server Type    : MySQL
 Target Server Version : 80039 (8.0.39)
 File Encoding         : 65001

 Date: 14/11/2025 12:26:37
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for category_info
-- ----------------------------
DROP TABLE IF EXISTS `category_info`;
CREATE TABLE `category_info`  (
  `category_id` int NOT NULL AUTO_INCREMENT COMMENT '自增分类ID',
  `category_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类编码',
  `category_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `p_category_id` int NOT NULL COMMENT '父类分类id',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图标',
  `background` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '背景图',
  `sort` tinyint NOT NULL COMMENT '排序号',
  PRIMARY KEY (`category_id`) USING BTREE,
  UNIQUE INDEX `idx_key_category_code`(`category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 43 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category_info
-- ----------------------------
INSERT INTO `category_info` VALUES (19, '1', '编程', 0, 'temp/202505/vO9gebFe4ZekFELhz8v72IZlnpTp39.jpg', 'temp/202505/tZK1pKj12PkMp502bS4tDe52GemDZw.png', 1);
INSERT INTO `category_info` VALUES (20, '2', '人工智能', 0, NULL, NULL, 2);
INSERT INTO `category_info` VALUES (21, '3', '运动', 0, NULL, NULL, 3);
INSERT INTO `category_info` VALUES (22, '4', '美食', 0, NULL, NULL, 4);
INSERT INTO `category_info` VALUES (23, '5', '汽车', 0, NULL, NULL, 5);
INSERT INTO `category_info` VALUES (24, '6', '音乐', 0, NULL, NULL, 6);
INSERT INTO `category_info` VALUES (25, '7', '动画', 0, NULL, NULL, 7);
INSERT INTO `category_info` VALUES (26, '8', '电影', 0, NULL, NULL, 8);
INSERT INTO `category_info` VALUES (27, '9', '知识', 0, NULL, NULL, 9);
INSERT INTO `category_info` VALUES (28, '10', '搞笑', 0, NULL, NULL, 10);
INSERT INTO `category_info` VALUES (29, '11', '短剧', 0, NULL, NULL, 11);
INSERT INTO `category_info` VALUES (30, '12', '户外', 0, NULL, NULL, 12);
INSERT INTO `category_info` VALUES (31, '13', '新闻', 0, NULL, NULL, 13);
INSERT INTO `category_info` VALUES (32, '14', '生活', 0, NULL, NULL, 14);
INSERT INTO `category_info` VALUES (33, '15', '纪录片', 0, NULL, NULL, 15);
INSERT INTO `category_info` VALUES (34, '16', '科技', 0, NULL, NULL, 16);
INSERT INTO `category_info` VALUES (35, '17', '舞蹈', 0, NULL, NULL, 17);
INSERT INTO `category_info` VALUES (36, '18', '动物', 0, NULL, NULL, 18);
INSERT INTO `category_info` VALUES (37, '19', '更多', 0, NULL, NULL, 20);
INSERT INTO `category_info` VALUES (38, '20', '游戏', 0, NULL, NULL, 19);
INSERT INTO `category_info` VALUES (39, '21', '前端', 19, NULL, NULL, 21);
INSERT INTO `category_info` VALUES (40, '22', '后端', 19, NULL, NULL, 22);
INSERT INTO `category_info` VALUES (41, '23', 'Pytorch', 20, NULL, NULL, 23);
INSERT INTO `category_info` VALUES (42, '24', 'NBA', 21, NULL, NULL, 24);

-- ----------------------------
-- Table structure for statistics_info
-- ----------------------------
DROP TABLE IF EXISTS `statistics_info`;
CREATE TABLE `statistics_info`  (
  `statistics_date` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '统计日期',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `data_type` tinyint(1) NOT NULL COMMENT '数据统计类型',
  `statistics_count` int NULL DEFAULT NULL COMMENT '统计数量',
  PRIMARY KEY (`statistics_date`, `user_id`, `data_type`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '数据统计' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of statistics_info
-- ----------------------------

-- ----------------------------
-- Table structure for user_action
-- ----------------------------
DROP TABLE IF EXISTS `user_action`;
CREATE TABLE `user_action`  (
  `action_id` int NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `video_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频用户ID',
  `comment_id` int NOT NULL DEFAULT 0 COMMENT '评论ID',
  `action_type` tinyint(1) NOT NULL COMMENT '0:评论喜欢点赞 1:讨厌评论 2:视频点赞 3:视频收藏 4:视频投币',
  `action_count` int NOT NULL COMMENT '数量',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `action_time` datetime NOT NULL COMMENT '操作时间',
  PRIMARY KEY (`action_id`) USING BTREE,
  UNIQUE INDEX `idx_key_video_comment_type_user`(`video_id` ASC, `comment_id` ASC, `action_type` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_video_id`(`video_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_type`(`action_type` ASC) USING BTREE,
  INDEX `idx_action_time`(`action_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 146 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户行为，点赞，评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_action
-- ----------------------------
INSERT INTO `user_action` VALUES (137, 'OijSwzUfev', '4251034621', 0, 2, 1, '4251034621', '2025-05-12 22:09:22');
INSERT INTO `user_action` VALUES (138, 'OijSwzUfev', '4251034621', 0, 3, 1, '4251034621', '2025-05-12 22:09:28');
INSERT INTO `user_action` VALUES (139, '4BxcvAHJTx', '4251034621', 0, 4, 1, '9382368485', '2025-05-13 00:43:39');
INSERT INTO `user_action` VALUES (140, '4BxcvAHJTx', '4251034621', 0, 2, 1, '9382368485', '2025-05-13 00:43:40');
INSERT INTO `user_action` VALUES (141, '4BxcvAHJTx', '4251034621', 0, 3, 1, '9382368485', '2025-05-13 00:43:41');
INSERT INTO `user_action` VALUES (142, 'MtbHeaSZJ3', '4251034621', 0, 2, 1, '9382368485', '2025-05-13 10:00:52');
INSERT INTO `user_action` VALUES (143, 'MtbHeaSZJ3', '4251034621', 0, 3, 1, '9382368485', '2025-05-13 10:00:52');
INSERT INTO `user_action` VALUES (144, '4BxcvAHJTx', '4251034621', 0, 2, 1, '4251034621', '2025-05-15 16:16:13');
INSERT INTO `user_action` VALUES (145, '4BxcvAHJTx', '4251034621', 0, 3, 1, '4251034621', '2025-05-15 16:16:14');

-- ----------------------------
-- Table structure for user_focus
-- ----------------------------
DROP TABLE IF EXISTS `user_focus`;
CREATE TABLE `user_focus`  (
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `focus_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户粉丝ID',
  `focus_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`, `focus_user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_focus
-- ----------------------------
INSERT INTO `user_focus` VALUES ('9382368485', '4251034621', '2025-05-13 00:43:23');

-- ----------------------------
-- Table structure for user_info
-- ----------------------------
DROP TABLE IF EXISTS `user_info`;
CREATE TABLE `user_info`  (
  `user_id` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户id',
  `nick_name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '昵称',
  `email` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `password` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `sex` tinyint(1) NULL DEFAULT NULL COMMENT '0:女 1:男 2:未知',
  `birthday` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '出生日期',
  `school` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学校',
  `person_introduction` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '个人简介',
  `join_time` datetime NOT NULL COMMENT '加入时间',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `last_login_ip` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '最后登录IP',
  `status` tinyint(1) NOT NULL COMMENT '0:禁用 1:正常',
  `notice_info` varchar(300) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '空间公告',
  `total_coin_count` int NOT NULL COMMENT '硬币总数量',
  `current_coin_count` int NOT NULL COMMENT '当前硬币数量',
  `theme` tinyint(1) NOT NULL COMMENT '主题',
  `avatar` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户头像',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `id_nick_name`(`nick_name`) USING BTREE,
  UNIQUE INDEX `idx_key_email`(`email`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_info
-- ----------------------------
INSERT INTO `user_info` VALUES ('4251034621', '程序员徐坤', 'test@qq.com', 'a30e432580be31c6f2697c492a3a1923', 1, '2004-05-04', '郑州轻工业大学', '平平淡淡', '2025-05-12 21:55:01', '2025-06-14 21:37:48', '192.168.31.18', 1, '热爱技术的大学生', 10, 5, 9, 'cover/20250512/WjRbzmhLwaGP2zORTUODODhbC8n2hR.png');
INSERT INTO `user_info` VALUES ('9382368485', '程序员坤坤', 'test02@qq.com', 'a30e432580be31c6f2697c492a3a1923', 1, '2003-05-22', '北京大学', '天真烂漫', '2025-05-13 00:42:05', '2025-05-13 09:17:50', '172.20.10.2', 1, '我是一个8岁的小朋友', 11, 5, 10, 'cover/20250513/Br1sN9JlvN3x9xhIY2c2jfSjPT5KPV.png');
INSERT INTO `user_info` VALUES ('5245352408', 'test', '123456@qq.com', 'a30e432580be31c6f2697c492a3a1923', 0, NULL, NULL, NULL, '2025-06-14 21:33:26', NULL, NULL, 1, NULL, 10, 10, 1, NULL);

-- ----------------------------
-- Table structure for user_message
-- ----------------------------
DROP TABLE IF EXISTS `user_message`;
CREATE TABLE `user_message`  (
  `message_id` int NOT NULL AUTO_INCREMENT COMMENT '消息ID自增',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主体',
  `message_type` tinyint(1) NULL DEFAULT NULL COMMENT '消息类型',
  `send_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '发送人ID',
  `read_type` tinyint(1) NULL DEFAULT NULL COMMENT '0:未读;1:已读',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `extend_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '扩展信息',
  PRIMARY KEY (`message_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_read_type`(`read_type` ASC) USING BTREE,
  INDEX `idx_message_type`(`message_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 64 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_message
-- ----------------------------
INSERT INTO `user_message` VALUES (34, '4251034621', 'OijSwzUfev', 1, NULL, 0, '2025-05-12 22:08:43', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (35, '4251034621', 'NkRKwKbL3H', 1, NULL, 0, '2025-05-12 22:24:57', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (36, '4251034621', 'tCOgXZ1wee', 1, NULL, 0, '2025-05-12 22:25:05', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (37, '4251034621', 'aCUd9QFZHb', 1, NULL, 0, '2025-05-12 22:29:35', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (38, '4251034621', 'PD7frufJU9', 1, NULL, 0, '2025-05-12 22:48:43', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (39, '4251034621', 'aWPIWG62CM', 1, NULL, 0, '2025-05-12 23:00:18', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (40, '4251034621', 'ZB8Cji6ibj', 1, NULL, 0, '2025-05-12 23:00:20', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (41, '4251034621', 'xQ9Pa5cHSo', 1, NULL, 0, '2025-05-12 23:00:23', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (42, '4251034621', '7VXQxGF71W', 1, NULL, 0, '2025-05-12 23:00:25', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (43, '4251034621', '4BxcvAHJTx', 1, NULL, 0, '2025-05-12 23:04:15', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (44, '4251034621', 'MtbHeaSZJ3', 1, NULL, 0, '2025-05-13 00:11:09', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (45, '4251034621', 'jbgQn6Essi', 1, NULL, 0, '2025-05-13 00:18:48', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (46, '4251034621', 'e4HoMiH4fN', 1, NULL, 0, '2025-05-13 00:18:51', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (47, '4251034621', '1oT4nR6bGR', 1, NULL, 0, '2025-05-13 00:18:54', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (48, '4251034621', '1oT4nR6bGR', 1, NULL, 0, '2025-05-13 00:21:11', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (49, '4251034621', '1oT4nR6bGR', 1, NULL, 0, '2025-05-13 00:23:00', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (50, '4251034621', '1oT4nR6bGR', 1, NULL, 0, '2025-05-13 00:27:30', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (51, '4251034621', 'KrbLU21GwC', 1, NULL, 0, '2025-05-13 00:29:17', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (52, '4251034621', 'Ww4ntRsAyo', 1, NULL, 0, '2025-05-13 00:29:19', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (53, '4251034621', 'GFiH8b6EPx', 1, NULL, 0, '2025-05-13 00:33:15', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (54, '4251034621', 'Cp8BqtkS3u', 1, NULL, 0, '2025-05-13 00:33:17', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (55, '4251034621', '87e8jRFlW7', 1, NULL, 0, '2025-05-13 00:35:49', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (56, '4251034621', 'gLqungy3b9', 1, NULL, 0, '2025-05-13 00:35:51', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (57, '4251034621', 'ZIwtmVahtl', 1, NULL, 0, '2025-05-13 00:39:06', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (58, '4251034621', 'uGKy6OMd6q', 1, NULL, 0, '2025-05-13 00:39:08', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (59, '4251034621', '4BxcvAHJTx', 2, '9382368485', 0, '2025-05-13 00:43:39', '{}');
INSERT INTO `user_message` VALUES (60, '4251034621', '4BxcvAHJTx', 3, '9382368485', 0, '2025-05-13 00:43:41', '{}');
INSERT INTO `user_message` VALUES (61, '9382368485', 'zpozVjLSbH', 1, NULL, 1, '2025-05-13 09:33:47', '{\"auditStatus\":3}');
INSERT INTO `user_message` VALUES (62, '4251034621', 'MtbHeaSZJ3', 2, '9382368485', 0, '2025-05-13 10:00:52', '{}');
INSERT INTO `user_message` VALUES (63, '4251034621', 'MtbHeaSZJ3', 3, '9382368485', 0, '2025-05-13 10:00:52', '{}');

-- ----------------------------
-- Table structure for user_video_series
-- ----------------------------
DROP TABLE IF EXISTS `user_video_series`;
CREATE TABLE `user_video_series`  (
  `series_id` int NOT NULL AUTO_INCREMENT COMMENT '列表ID',
  `series_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '列表名称',
  `series_description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `sort` tinyint NOT NULL COMMENT '排序',
  `update_time` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`series_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户视频序列归档' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_video_series
-- ----------------------------
INSERT INTO `user_video_series` VALUES (8, '搞笑视频', NULL, '4251034621', 1, '2025-05-13 00:39:56');
INSERT INTO `user_video_series` VALUES (9, '知识科技', NULL, '4251034621', 2, '2025-05-13 00:40:19');
INSERT INTO `user_video_series` VALUES (10, '美女跳舞', NULL, '4251034621', 3, '2025-05-13 00:40:46');
INSERT INTO `user_video_series` VALUES (11, '音乐', NULL, '4251034621', 4, '2025-05-13 00:41:05');
INSERT INTO `user_video_series` VALUES (12, '搞笑', NULL, '9382368485', 1, '2025-05-13 09:35:36');

-- ----------------------------
-- Table structure for user_video_series_video
-- ----------------------------
DROP TABLE IF EXISTS `user_video_series_video`;
CREATE TABLE `user_video_series_video`  (
  `series_id` int NOT NULL COMMENT '列表ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `sort` tinyint NOT NULL COMMENT '排序',
  PRIMARY KEY (`series_id`, `video_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_video_series_video
-- ----------------------------
INSERT INTO `user_video_series_video` VALUES (8, 'uGKy6OMd6q', '4251034621', 3);
INSERT INTO `user_video_series_video` VALUES (8, 'Ww4ntRsAyo', '4251034621', 2);
INSERT INTO `user_video_series_video` VALUES (8, 'ZIwtmVahtl', '4251034621', 4);
INSERT INTO `user_video_series_video` VALUES (9, '1oT4nR6bGR', '4251034621', 1);
INSERT INTO `user_video_series_video` VALUES (9, 'e4HoMiH4fN', '4251034621', 2);
INSERT INTO `user_video_series_video` VALUES (10, 'aWPIWG62CM', '4251034621', 1);
INSERT INTO `user_video_series_video` VALUES (10, 'PD7frufJU9', '4251034621', 2);
INSERT INTO `user_video_series_video` VALUES (10, 'xQ9Pa5cHSo', '4251034621', 3);
INSERT INTO `user_video_series_video` VALUES (10, 'ZB8Cji6ibj', '4251034621', 4);
INSERT INTO `user_video_series_video` VALUES (11, 'Cp8BqtkS3u', '4251034621', 2);
INSERT INTO `user_video_series_video` VALUES (11, 'GFiH8b6EPx', '4251034621', 1);
INSERT INTO `user_video_series_video` VALUES (12, 'zpozVjLSbH', '9382368485', 1);

-- ----------------------------
-- Table structure for video_comment
-- ----------------------------
DROP TABLE IF EXISTS `video_comment`;
CREATE TABLE `video_comment`  (
  `comment_id` int NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `p_comment_id` int NOT NULL COMMENT '父级评论ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `video_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频用户ID',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '回复内容',
  `img_path` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片',
  `user_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `reply_user_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '回复人ID',
  `top_type` tinyint NULL DEFAULT 0 COMMENT '0:未置顶 1: 置顶',
  `post_time` datetime NOT NULL COMMENT '发布时间',
  `like_count` int NULL DEFAULT 0 COMMENT '喜欢数量',
  `hate_count` int NULL DEFAULT 0 COMMENT '讨厌数量',
  PRIMARY KEY (`comment_id`) USING BTREE,
  INDEX `idx_post_time`(`post_time` ASC) USING BTREE,
  INDEX `idx_top`(`top_type` ASC) USING BTREE,
  INDEX `idx_p_id`(`p_comment_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_video_id`(`video_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 62 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_comment
-- ----------------------------
INSERT INTO `video_comment` VALUES (55, 0, 'OijSwzUfev', '4251034621', '111', '', '4251034621', NULL, 0, '2025-05-12 22:09:31', 0, 0);
INSERT INTO `video_comment` VALUES (56, 55, 'OijSwzUfev', '4251034621', 'ttt', NULL, '4251034621', NULL, 0, '2025-05-12 22:09:36', 0, 0);
INSERT INTO `video_comment` VALUES (57, 55, 'OijSwzUfev', '4251034621', 'aaa', NULL, '4251034621', '4251034621', 0, '2025-05-12 22:09:40', 0, 0);
INSERT INTO `video_comment` VALUES (58, 0, 'zpozVjLSbH', '9382368485', '沙发😀', 'cover/20250513/IuXGMgKrydSwWOeaPo4551lgBUSJ21.png', '9382368485', NULL, 0, '2025-05-13 09:36:55', 0, 0);
INSERT INTO `video_comment` VALUES (59, 0, '4BxcvAHJTx', '4251034621', '11111', '', '4251034621', NULL, 0, '2025-05-15 16:16:58', 0, 0);
INSERT INTO `video_comment` VALUES (60, 59, '4BxcvAHJTx', '4251034621', 'qqqq', NULL, '4251034621', NULL, 0, '2025-05-15 16:17:02', 0, 0);
INSERT INTO `video_comment` VALUES (61, 59, '4BxcvAHJTx', '4251034621', 'ddddd', NULL, '4251034621', '4251034621', 0, '2025-05-15 16:17:05', 0, 0);

-- ----------------------------
-- Table structure for video_danmu
-- ----------------------------
DROP TABLE IF EXISTS `video_danmu`;
CREATE TABLE `video_danmu`  (
  `danmu_id` int NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `file_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '唯一ID',
  `user_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `post_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `text` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '内容',
  `mode` tinyint(1) NULL DEFAULT NULL COMMENT '展示位置',
  `color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '颜色',
  `time` int NULL DEFAULT NULL COMMENT '展示时间',
  PRIMARY KEY (`danmu_id`) USING BTREE,
  INDEX `idx_file_id`(`file_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 50 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '视频弹幕' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_danmu
-- ----------------------------
INSERT INTO `video_danmu` VALUES (48, 'zpozVjLSbH', 'SG4QEvIsn0wkqTZNj38O', '9382368485', '2025-05-13 09:38:07', '郑州轻工业大学坤坤报道', 0, '#FFFFFF', 1);
INSERT INTO `video_danmu` VALUES (49, 'ZIwtmVahtl', 'ZXuFyTiI5z7wHv0jlpJa', '4251034621', '2025-05-14 15:21:37', 'test', 0, '#FFFFFF', 4);

-- ----------------------------
-- Table structure for video_info
-- ----------------------------
DROP TABLE IF EXISTS `video_info`;
CREATE TABLE `video_info`  (
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `video_cover` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频封面',
  `video_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频名称',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `last_update_time` datetime NOT NULL COMMENT '最后更新时间',
  `p_category_id` int NOT NULL COMMENT '父级分类ID',
  `category_id` int NULL DEFAULT NULL COMMENT '分类ID',
  `post_type` tinyint NOT NULL COMMENT '0:自制作 1:转载',
  `origin_info` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '源资源说明',
  `tags` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签',
  `introduction` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '简介',
  `interaction` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '互动设置',
  `duration` int NULL DEFAULT NULL COMMENT '持续时间（秒）',
  `play_count` int NULL DEFAULT 0 COMMENT '播放数量',
  `like_count` int NULL DEFAULT 0 COMMENT '点赞数量',
  `danmu_count` int NULL DEFAULT 0 COMMENT '弹幕数量',
  `comment_count` int NULL DEFAULT 0 COMMENT '评论数量',
  `coin_count` int NULL DEFAULT 0 COMMENT '投币数量',
  `collect_count` int NULL DEFAULT 0 COMMENT '收藏数量',
  `recommend_type` tinyint(1) NULL DEFAULT 0 COMMENT '是否推荐0:未推荐 1:已推荐',
  `last_play_time` datetime NULL DEFAULT NULL COMMENT '最后播放时间',
  PRIMARY KEY (`video_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_pcategory_id`(`p_category_id` ASC) USING BTREE,
  INDEX `idx_recommend_type`(`recommend_type` ASC) USING BTREE,
  INDEX `idx_last_upload_time`(`last_play_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '视频信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info
-- ----------------------------
INSERT INTO `video_info` VALUES ('1oT4nR6bGR', 'cover/20250513/RkLFgQfmBTEo8PnrHIpMqoqGGPlNjs.png', '十分钟学会编程的本质 - 零基础入门 【收藏级】【Re01从零开始的编程之路】-360P 流畅-HEVC', '4251034621', '2025-05-13 00:14:16', '2025-05-13 00:14:16', 19, 39, 0, NULL, '编程', NULL, NULL, 8037, 2, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('4BxcvAHJTx', 'cover/20250512/UqoElOmyxk8ZG049WKIKcGRPxdWlpA.png', '如果你野心勃勃但懒惰？陀思妥耶夫斯基教你，重获心力-360P 流畅-AVC', '4251034621', '2025-05-12 23:04:05', '2025-05-12 23:04:05', 27, NULL, 0, NULL, '人生', NULL, NULL, 1444, 7, 2, 0, 1, 1, 2, 1, '2025-05-15 16:15:22');
INSERT INTO `video_info` VALUES ('7VXQxGF71W', 'cover/20250512/SB9vFTIRhzslq1K0azAohcoeEH9xkk.png', '“每天一遍，防止早恋”-360P 流畅-AVC', '4251034621', '2025-05-12 22:55:05', '2025-05-12 22:55:05', 32, NULL, 0, NULL, '美女,早恋', NULL, NULL, 163, 2, 0, 0, 0, 0, 0, 1, '2025-05-14 14:09:54');
INSERT INTO `video_info` VALUES ('87e8jRFlW7', 'cover/20250513/WoRhrwIsJ1pqoFnvKh6GTVoe2DiNax.png', '“跪下的那一刻，艺术达到了顶峰！”-360P 流畅-AVC', '4251034621', '2025-05-13 00:34:38', '2025-05-13 00:34:38', 27, NULL, 0, NULL, '知识', NULL, NULL, 1237, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('aCUd9QFZHb', 'cover/20250512/RqsKy87AAaTnPICZChaieRXJkTDsp6.png', '1-星期天胖龙给儿子做个“小炒牛肉”儿子两碗米不够吃，馋坏了-360P 流畅-AVC', '4251034621', '2025-05-12 22:29:25', '2025-05-12 22:29:25', 22, NULL, 0, NULL, '干饭', '胖龙', NULL, 261, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('aWPIWG62CM', 'cover/20250512/p1u1UlC5ree8FbWVjBrsJ8OTcI3mrO.png', '美女跳舞视频-360P 流畅-AVC', '4251034621', '2025-05-12 23:00:08', '2025-05-12 23:00:08', 21, NULL, 0, NULL, '美女', NULL, NULL, 96, 1, 0, 0, 0, 0, 0, 1, NULL);
INSERT INTO `video_info` VALUES ('Cp8BqtkS3u', 'cover/20250513/2ge2e7v3mY5PPfwnUsMPrHAg3ctU68.png', '《反方向的钟》你 为什么不爱我-360P 流畅-AVC', '4251034621', '2025-05-13 00:31:31', '2025-05-13 00:31:31', 24, NULL, 0, NULL, '反方向的钟', NULL, NULL, 112, 3, 0, 0, 0, 0, 0, 1, NULL);
INSERT INTO `video_info` VALUES ('e4HoMiH4fN', 'cover/20250513/mkh8n5Oh2mEhhBCmSCQ6bdtIQMOUOh.png', '搞了一个世界上最小的V8发动机！声音简直了……-360P 流畅-AVC', '4251034621', '2025-05-13 00:13:32', '2025-05-13 00:13:32', 34, NULL, 0, NULL, '科技', NULL, NULL, 289, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('GFiH8b6EPx', 'cover/20250513/BMGrr5dWKt578XklxHYNOuki8bnguh.png', '”我真的爱你，句句不轻易。”我是否是你的《唯一》？-360P 流畅-AVC', '4251034621', '2025-05-13 00:32:40', '2025-05-13 00:32:40', 24, NULL, 0, NULL, '唯一', NULL, NULL, 251, 0, 0, 0, 0, 0, 0, 1, NULL);
INSERT INTO `video_info` VALUES ('gLqungy3b9', 'cover/20250513/okUnS7jFRCylgWRT2EmL5vCHbeNiXq.png', '这才是属于我们“二十一世纪”的时代！！！-360P 流畅-AVC', '4251034621', '2025-05-13 00:35:39', '2025-05-13 00:35:39', 25, NULL, 0, NULL, '剪辑', NULL, NULL, 1043, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('jbgQn6Essi', 'cover/20250513/c8Tf7jOCdhXZpH5vtzVWdyi33MTqE3.png', '1-好评如潮却全员解散的国产游戏 被玩家狂买10w份救活了【Tap纪录片 苍翼混沌效应】-360P 流畅-AVC', '4251034621', '2025-05-13 00:13:07', '2025-05-13 00:13:07', 38, NULL, 0, NULL, '游戏', NULL, NULL, 7538, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('KrbLU21GwC', 'cover/20250513/mROPhng1SiQ4gBRkE2bu0Us386eSXQ.png', '2025年必胜客自助到底值不值？真实测评！-360P 流畅-AVC', '4251034621', '2025-05-13 00:29:03', '2025-05-13 00:29:03', 22, NULL, 0, NULL, '美食', NULL, NULL, 699, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('MtbHeaSZJ3', 'cover/20250513/tmq0OtJArYeIBM6n3pd7D2PLOdrgCp.png', '【4K60FPS】邓紫棋《唯一》超好听神曲！你真的懂唯⼀的定义-360P 流畅-AVC', '4251034621', '2025-05-13 00:09:24', '2025-05-13 00:09:24', 24, NULL, 0, NULL, '唯一,邓紫棋', NULL, NULL, 804, 7, 1, 0, 0, 0, 1, 1, '2025-05-14 14:24:41');
INSERT INTO `video_info` VALUES ('NkRKwKbL3H', 'cover/20250512/Fu2lha0QwlAFd67IL0FS66M9pGseMw.png', '拉丝芝士番茄鸡肉蔬菜土豆塔｜营养健康早餐-360P 流畅-AVC', '4251034621', '2025-05-12 22:24:45', '2025-05-12 22:24:45', 22, NULL, 0, NULL, '美食', '美食', NULL, 1474, 9, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('OijSwzUfev', 'cover/20250512/P3YdzJ4FafRHyslwWAwYr3mD73OaOZ.png', '【搞笑发布】张飞', '4251034621', '2025-05-12 22:05:44', '2025-05-12 22:05:44', 28, NULL, 0, NULL, '搞笑', '搞笑视频', NULL, 106, 1, 1, 0, 1, 0, 1, 0, NULL);
INSERT INTO `video_info` VALUES ('PD7frufJU9', 'cover/20250512/Y3I0BadbXsgNOouX31eTD1HgKCcV6b.png', '盘点那些有趣的灵魂舞者，有趣的灵魂在一起快乐加倍！-360P 流畅-AVC', '4251034621', '2025-05-12 22:48:29', '2025-05-12 22:48:29', 32, NULL, 0, NULL, '美女,舞蹈', NULL, NULL, 303, 1, 0, 0, 0, 0, 0, 1, NULL);
INSERT INTO `video_info` VALUES ('tCOgXZ1wee', 'cover/20250512/yiY2LCRAsUQWpbZTQ7CduH1J9E4vz6.png', '墨西哥辣鸡肉能量碗Chipotle Chicken Burrito Bowl-360P 流畅-AVC', '4251034621', '2025-05-12 22:23:01', '2025-05-12 22:23:01', 22, NULL, 0, NULL, '美食', '美食素材', NULL, 1374, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('uGKy6OMd6q', 'cover/20250513/4fsEjzdmrNgrF7ufvP5J38bFb0cIpF.png', '治愈系！姿态被水友怂恿查房西瓜mm：这个听着还挺诱惑的！-360P 流畅-AVC', '4251034621', '2025-05-13 00:38:35', '2025-05-13 00:38:35', 28, NULL, 0, NULL, '姿态,游戏', NULL, NULL, 288, 0, 0, 0, 0, 0, 0, 1, NULL);
INSERT INTO `video_info` VALUES ('Ww4ntRsAyo', 'cover/20250513/HvQzAqPbVQ9iy1YbWKGjXGa2qvJJIC.png', '搞笑小品：当林黛玉说话句句都有梗时-360P 流畅-AVC', '4251034621', '2025-05-13 00:27:58', '2025-05-13 00:27:58', 28, NULL, 0, NULL, '小品,搞笑', NULL, NULL, 142, 0, 0, 0, 0, 0, 0, 0, NULL);
INSERT INTO `video_info` VALUES ('xQ9Pa5cHSo', 'cover/20250512/LGPh3sVxR0Yfk8aXwX7vR6CBeGadRz.png', '美女跳舞合集-360P 流畅-AVC', '4251034621', '2025-05-12 22:56:45', '2025-05-12 22:56:45', 32, NULL, 0, NULL, '美女,跳舞', NULL, NULL, 1518, 0, 0, 0, 0, 0, 0, 1, NULL);
INSERT INTO `video_info` VALUES ('ZB8Cji6ibj', 'cover/20250512/utCs55eWyZGzOEEDFntrIBQxZEnijV.png', '美女甜心跳舞-360P 流畅-AVC', '4251034621', '2025-05-12 22:58:47', '2025-05-12 22:58:47', 32, NULL, 0, NULL, '美女', NULL, NULL, 3326, 2, 0, 0, 0, 0, 0, 1, NULL);
INSERT INTO `video_info` VALUES ('ZIwtmVahtl', 'cover/20250513/Y0Cid9w5zUeYf9dkv2FdOFGSggGawU.png', '姿态好奇查房西瓜妹妹，结果却吓的猛掐自己的人中！-360P 流畅-AVC', '4251034621', '2025-05-13 00:38:56', '2025-05-13 00:38:56', 28, NULL, 0, NULL, '游戏', NULL, NULL, 66, 4, 0, 1, 0, 0, 0, 1, '2025-05-14 15:21:32');
INSERT INTO `video_info` VALUES ('zpozVjLSbH', 'cover/20250513/qsrkcrD3VZwnJlNx4u0o2Ne1d1AmV3.png', '1-搞笑小品：当林黛玉说话句句都有梗时-360P 流畅-AVC', '9382368485', '2025-05-13 09:32:15', '2025-05-13 09:32:15', 28, NULL, 0, NULL, '小品', '这是一个搞笑的小品', NULL, 216, 2, 0, 1, 1, 0, 0, 0, NULL);

-- ----------------------------
-- Table structure for video_info_file
-- ----------------------------
DROP TABLE IF EXISTS `video_info_file`;
CREATE TABLE `video_info_file`  (
  `file_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '唯一ID',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `file_index` int NOT NULL COMMENT '文件索引',
  `file_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件名',
  `file_size` bigint NULL DEFAULT NULL COMMENT '文件大小',
  `file_path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件路径',
  `duration` int NULL DEFAULT NULL COMMENT '持续时间（秒）',
  PRIMARY KEY (`file_id`) USING BTREE,
  INDEX `idx_video_id`(`video_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '视频文件信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info_file
-- ----------------------------
INSERT INTO `video_info_file` VALUES ('0d91sS4CTH0Adn9RjhVn', '4251034621', 'ZB8Cji6ibj', 2, '15-美女跳舞合集15-360P 流畅-AVC', 54782896, 'video/20250512/4251034621LFZzdsHvQMJLqgT', 722);
INSERT INTO `video_info_file` VALUES ('1VR54SiQRtwGaKTGo5fi', '4251034621', 'tCOgXZ1wee', 1, '1-墨西哥辣鸡肉能量碗Chipotle Chicken Burrito Bowl-360P 流畅-AVC', 3842356, 'video/20250512/4251034621xJyTQx52PklrOBJ', 123);
INSERT INTO `video_info_file` VALUES ('2kK49rBl42RcuhJlacSv', '4251034621', 'Ww4ntRsAyo', 1, '1-搞笑小品：当林黛玉说话句句都有梗时-360P 流畅-AVC', 5610547, 'video/20250513/4251034621p60CUcHJUVIKW7Y', 142);
INSERT INTO `video_info_file` VALUES ('2w9RwGwcIXEtusfczYFP', '4251034621', '87e8jRFlW7', 3, '3-“少年，又怀疑自己不是主角了吗？”-360P 流畅-AVC', 6614791, 'video/20250513/4251034621mQxYhSIBpOirZso', 86);
INSERT INTO `video_info_file` VALUES ('3ADiVoL3siuoW8OE4AwW', '4251034621', 'ZB8Cji6ibj', 3, '16-美女跳舞合集16-360P 流畅-AVC', 13701630, 'video/20250512/4251034621KMBft4qCcruLITZ', 213);
INSERT INTO `video_info_file` VALUES ('4fL6t9Jmk2QxVJDizZEN', '4251034621', 'jbgQn6Essi', 5, '5-未成年开团买谷，成了不用坐牢的骗钱生意？-360P 流畅-AVC', 30540630, 'video/20250513/4251034621UqpTcN5gVGjsqYJ', 936);
INSERT INTO `video_info_file` VALUES ('4LphwFhg68DPGwtDUCWy', '4251034621', '1oT4nR6bGR', 2, '2-2-有手就会的第一行代码 - 零基础入门 【极简版】【Re01从零开始的编程之路】-360P 流畅-HEVC', 9970930, 'video/20250513/4251034621a9ZjtbE7C3KcQdh', 439);
INSERT INTO `video_info_file` VALUES ('4z6q3kSIAQHqJ3BNsdtb', '4251034621', 'tCOgXZ1wee', 7, '7-地中海意式青酱鸡肉奶酪玛格丽特三明治&夏日蜜桃罗勒冰茶-360P 流畅-AVC', 2814271, 'video/20250512/4251034621gioRgZ3py0nx6I7', 110);
INSERT INTO `video_info_file` VALUES ('5s15rnnnzNcQQtqe13dq', '4251034621', '1oT4nR6bGR', 1, '1-1-十分钟学会编程的本质 - 零基础入门 【收藏级】【Re01从零开始的编程之路】-360P 流畅-HEVC', 37051466, 'video/20250513/4251034621vbsjTSM07l4jO3E', 698);
INSERT INTO `video_info_file` VALUES ('5UMYNn3VOqrsUANp8SJT', '4251034621', 'tCOgXZ1wee', 6, '6-森林红烩芝士猎人炖鸡超浓郁一锅端️-360P 流畅-AVC', 3696046, 'video/20250512/4251034621gHwBLVW9MKUkcYj', 125);
INSERT INTO `video_info_file` VALUES ('6YDZuwt79hRkhyaBBkj8', '4251034621', '1oT4nR6bGR', 6, '6-html 基础-360P 流畅-HEVC', 18069189, 'video/20250513/4251034621XdnFBQIpEqdQIbP', 707);
INSERT INTO `video_info_file` VALUES ('7FcvaIH5Phn2EbWW7hZu', '4251034621', 'OijSwzUfev', 1, 'test2', 4540757, 'video/20250512/4251034621wK5B1ZnQEjzmFK8', 106);
INSERT INTO `video_info_file` VALUES ('8LOsMHjJoOtRtg7EO7b7', '4251034621', '1oT4nR6bGR', 3, '3-3（升级）十分钟学会写网页-360P 流畅-HEVC', 17194765, 'video/20250513/4251034621urCeBWeqfAT8rPD', 677);
INSERT INTO `video_info_file` VALUES ('8OzrEH5kFhWDdQ6K3msB', '4251034621', 'tCOgXZ1wee', 5, '5-墨西哥风味鸡肉蔬菜牛油果土豆杯干净饮食减脂美味-360P 流畅-AVC', 2733940, 'video/20250512/4251034621ci71O5PoZrZpPIb', 119);
INSERT INTO `video_info_file` VALUES ('8QvHZCSnLoYme2W8NOr8', '4251034621', 'NkRKwKbL3H', 10, '19-法式巴斯克炖鸡｜健康浓郁一锅端-360P 流畅-AVC', 4324273, 'video/20250512/4251034621pTTTZw08swOm3UI', 119);
INSERT INTO `video_info_file` VALUES ('97uF1DPCVheKOQGNFdxc', '4251034621', 'aWPIWG62CM', 1, '12-美女跳舞合集12-360P 流畅-AVC', 7892799, 'video/20250512/4251034621vCgDNwIklA8XG2n', 96);
INSERT INTO `video_info_file` VALUES ('9JBdcdFXGRmF1ksXRRIR', '4251034621', 'xQ9Pa5cHSo', 2, '3-美女跳舞合集3-360P 流畅-AVC', 9047247, 'video/20250512/42510346211WqeVIx9kiKi1te', 116);
INSERT INTO `video_info_file` VALUES ('aPZXZoLHzhPtNp3bthd8', '4251034621', '87e8jRFlW7', 1, '1-“跪下的那一刻，艺术达到了顶峰！”-360P 流畅-AVC', 5196775, 'video/20250513/4251034621H3bYbAKauDcKJiA', 119);
INSERT INTO `video_info_file` VALUES ('Axqgg4DyqrQ2rBbZ64Be', '4251034621', 'MtbHeaSZJ3', 2, '2-【4K60FPS】邓紫棋《泡沫》经典情歌神曲！爱就好像是泡沫-360P 流畅-AVC', 11360430, 'video/20250513/4251034621tmK3WWS9ekPUWPk', 266);
INSERT INTO `video_info_file` VALUES ('Bb9U4KtdiuoeL5lnVSRA', '4251034621', 'tCOgXZ1wee', 8, '8-印度风香料酸奶烤鸡腿时蔬健康拼盘-360P 流畅-AVC', 5202093, 'video/20250512/4251034621QkknddAX2LxwZjX', 154);
INSERT INTO `video_info_file` VALUES ('bh2tBIj1EPzaKx0BQb07', '4251034621', 'NkRKwKbL3H', 9, '18-香煎鸡腿滑蛋贝果三明治+纯正澳白｜复刻Tims同款快手营养早餐-360P 流畅-AVC', 7020706, 'video/20250512/4251034621Camjs15i4PdyZ4y', 146);
INSERT INTO `video_info_file` VALUES ('bUNzeTV79ZY0ceiiTjoj', '4251034621', 'gLqungy3b9', 4, '4-“笑死，根本不会呼吸！”-360P 流畅-AVC', 10502926, 'video/20250513/4251034621ehlwuX4fvkdXyw2', 124);
INSERT INTO `video_info_file` VALUES ('Cm6D2qyX550gWOTptk26', '4251034621', 'tCOgXZ1wee', 10, '10-牛奶蔬菜炖鸡&玫瑰冰奶｜超浓郁简单健康一锅端-360P 流畅-AVC', 4227600, 'video/20250512/425103462148KiUmiiDcCYnbK', 152);
INSERT INTO `video_info_file` VALUES ('CNPVNNClXBuTHlBs6cDu', '4251034621', 'NkRKwKbL3H', 3, '12-春日龙井桂花茶香鸡荠菜马蹄脆笋春卷详细教程-360P 流畅-AVC', 6198225, 'video/20250512/4251034621GFfW9txRSmkLTvl', 188);
INSERT INTO `video_info_file` VALUES ('DoVBPpdyEKVzhJL2FDDc', '4251034621', 'xQ9Pa5cHSo', 7, '8-美女跳舞合集8-360P 流畅-AVC', 23272468, 'video/20250512/4251034621R8zIo0O3PU6OW9f', 305);
INSERT INTO `video_info_file` VALUES ('dVclVkbFLFu80fJGn7jb', '4251034621', 'xQ9Pa5cHSo', 9, '10-美女跳舞合集10-360P 流畅-AVC', 10700637, 'video/20250512/4251034621QuzmhYvL7CAds52', 181);
INSERT INTO `video_info_file` VALUES ('dxfqlx4Vz0VzOKKJgOHo', '4251034621', '1oT4nR6bGR', 10, '10-CSS Flex 布局：现代网站的主流布局方式【Re01从零开始的编程之路】-360P 流畅-HEVC', 25119525, 'video/20250513/4251034621jyQ0Mz7Y3rJhpAn', 1281);
INSERT INTO `video_info_file` VALUES ('eVetRgPR6TCPVZYLYmug', '4251034621', 'jbgQn6Essi', 6, '6-国产最大尺度Steam爆款，登顶热销榜靠的不是瑟瑟？【Tap纪录片 苏丹的游戏】-360P 流畅-AVC', 48085582, 'video/20250513/4251034621nR2HttsI4DOCh0T', 1207);
INSERT INTO `video_info_file` VALUES ('FbUj8OiKIrKUSJRWBr3g', '4251034621', 'ZB8Cji6ibj', 7, '20-美女跳舞合集20-360P 流畅-AVC', 31570442, 'video/20250512/4251034621bp1Wm94i4aANtF8', 395);
INSERT INTO `video_info_file` VALUES ('FLZHUnjAMrrUPgpthxg0', '4251034621', '87e8jRFlW7', 2, '2-“少年，大胆地往前走吧”-360P 流畅-AVC', 8204079, 'video/20250513/4251034621Sm5Mq3fyhV7nsh4', 225);
INSERT INTO `video_info_file` VALUES ('Ft0BNexeFTvEH07Bvd1H', '4251034621', 'xQ9Pa5cHSo', 6, '7-美女跳舞合集7-360P 流畅-AVC', 5633755, 'video/20250512/4251034621bgRkNwfsVOrTOIy', 104);
INSERT INTO `video_info_file` VALUES ('G5QpVEh5ph5EfYE90I82', '4251034621', 'GFiH8b6EPx', 1, '1-“我真的爱你，句句不轻易。”我是否是你的《唯一》？-360P 流畅-AVC', 8176157, 'video/20250513/4251034621oSRDeFrW0TJYtgj', 251);
INSERT INTO `video_info_file` VALUES ('gtj8XPkVAVgv22qetjzs', '4251034621', '1oT4nR6bGR', 7, '7-html 实践和图片路径问题-360P 流畅-HEVC', 19019924, 'video/20250513/4251034621DBhQIhTpNX5q668', 362);
INSERT INTO `video_info_file` VALUES ('hlrqs3mBAEGx3px2eA0K', '4251034621', '7VXQxGF71W', 1, '1-“每天一遍，防止早恋”-360P 流畅-AVC', 13736058, 'video/20250512/4251034621NHjeKk1ySmQhzXk', 163);
INSERT INTO `video_info_file` VALUES ('HpJI2HsAfFZfFVDPg0FB', '4251034621', 'NkRKwKbL3H', 6, '15-超浓郁法式苹果炖鸡&肉桂苹果红茶圣诞聚会必备-360P 流畅-AVC', 5686201, 'video/20250512/4251034621DQ1zRuYxBb91Qfe', 222);
INSERT INTO `video_info_file` VALUES ('hvK1VNMYhkYl6trkwNIC', '4251034621', 'MtbHeaSZJ3', 3, '3-【4K60FPS】邓紫棋经典歌曲集！华语乐坛的创作天后-360P 流畅-AVC', 10431595, 'video/20250513/4251034621EQ8FogBfVxLn99Z', 286);
INSERT INTO `video_info_file` VALUES ('iIUZHYOopNVHGEWBn1cL', '4251034621', 'jbgQn6Essi', 3, '3-评分9.7却被迫关服？拦着你氪金的离谱手游，能活下去吗？【Tap纪录片 召唤与合成】-360P 流畅-AVC', 38936925, 'video/20250513/4251034621lkd4u8Uko25kXFC', 947);
INSERT INTO `video_info_file` VALUES ('IyJk7y3YTOEMhddvstJv', '4251034621', 'ZB8Cji6ibj', 8, '21-美女跳舞合集21-360P 流畅-AVC', 14344484, 'video/20250512/42510346211EQ82XFRWuRRHF0', 240);
INSERT INTO `video_info_file` VALUES ('j3QwhnP4WqakeLvRzoJB', '4251034621', '87e8jRFlW7', 5, '5-“枪声响起的那一刻，艺术达到了巅峰！”-360P 流畅-AVC', 8511035, 'video/20250513/4251034621tcgo3I0v3RnQx5S', 118);
INSERT INTO `video_info_file` VALUES ('K5HtcPqK9jsons4M8vzM', '4251034621', 'tCOgXZ1wee', 2, '2-脆皮椒麻鸡排包菜三明治清爽酸辣开胃️-360P 流畅-AVC', 3073734, 'video/20250512/42510346214XAiudVbd8SCMuJ', 112);
INSERT INTO `video_info_file` VALUES ('kNtl6ZnktSBm13HGT0hT', '4251034621', 'gLqungy3b9', 6, '6-当她裙里拔枪那一刻！世界都惊呆了！！！-360P 流畅-AVC', 13728126, 'video/20250513/4251034621WuLt6xA2llSGLo3', 175);
INSERT INTO `video_info_file` VALUES ('kqtvzsMYn1cKKjUkAzGa', '4251034621', '4BxcvAHJTx', 1, '1-如果你野心勃勃但懒惰？陀思妥耶夫斯基教你，重获心力-360P 流畅-AVC', 40838348, 'video/20250512/4251034621S4paB9whdX2Ob54', 1444);
INSERT INTO `video_info_file` VALUES ('kseW4WxOpt8Q9WklewNE', '4251034621', 'jbgQn6Essi', 7, '7-今年好评率第一的国产游戏，为什么赚不到钱？-360P 流畅-AVC', 41486364, 'video/20250513/4251034621qvQI4iwZwja9QN9', 1048);
INSERT INTO `video_info_file` VALUES ('KUgrPWQGLNxLeaTKWoZO', '4251034621', 'xQ9Pa5cHSo', 10, '11-美女跳舞合集11-360P 流畅-AVC', 5447879, 'video/20250512/4251034621UXGxYQxI2bq01qL', 112);
INSERT INTO `video_info_file` VALUES ('lAWxt4I46rcu91zcOG7g', '4251034621', '87e8jRFlW7', 10, '10-“他跪下的那一刻，艺术达到了顶峰！”-360P 流畅-AVC', 4275313, 'video/20250513/42510346217CQPQlJvEWeqM5p', 130);
INSERT INTO `video_info_file` VALUES ('LDKUTktAHXXRXHRgJg2Y', '4251034621', 'MtbHeaSZJ3', 1, '1-【4K60FPS】邓紫棋《唯一》超好听神曲！你真的懂唯⼀的定义-360P 流畅-AVC', 15550636, 'video/20250513/4251034621Y9pOWQpbtzt7cdS', 252);
INSERT INTO `video_info_file` VALUES ('lREUG6BFY8McPYs6Myjl', '4251034621', 'gLqungy3b9', 5, '5-好家伙...是哪个鬼才教你这样剪视频的？-360P 流畅-AVC', 10536628, 'video/20250513/4251034621d2L0WkyW3MnGYIC', 123);
INSERT INTO `video_info_file` VALUES ('lrrsSOnHYResPshRmktn', '4251034621', 'ZB8Cji6ibj', 5, '18-美女跳舞合集18-360P 流畅-AVC', 19416757, 'video/20250512/4251034621YMEVZgaibNn63WY', 236);
INSERT INTO `video_info_file` VALUES ('MArPkI5FKZCWwAjyntWu', '4251034621', 'NkRKwKbL3H', 4, '13-照烧鸡腿卷心菜沙拉贝果三明治&南瓜溏心蛋温沙拉｜营养早餐 早午餐-360P 流畅-AVC', 4754450, 'video/20250512/4251034621fvhZvlxpJhbw072', 149);
INSERT INTO `video_info_file` VALUES ('mTwRJbzMEzSV1KSSYxop', '4251034621', '87e8jRFlW7', 7, '7-“孩子，你可能毁了一幅极美的画”-360P 流畅-AVC', 5500525, 'video/20250513/4251034621By05SbvGajqdCbA', 87);
INSERT INTO `video_info_file` VALUES ('okjVUigCHNRkOBXIay4m', '4251034621', 'NkRKwKbL3H', 8, '17-暖呼呼韩式辣炖鸡爪鱼饼锅&超人气蜂巢米酒-360P 流畅-AVC', 5106673, 'video/20250512/4251034621Zl1yyqOpCmuodBP', 153);
INSERT INTO `video_info_file` VALUES ('omiAC615SsWrQgaKhmTb', '4251034621', 'xQ9Pa5cHSo', 5, '6-美女跳舞合集6-360P 流畅-AVC', 10210239, 'video/20250512/4251034621rFbquwJYpxVinFq', 129);
INSERT INTO `video_info_file` VALUES ('OS5gMUWSl256YW857V8G', '4251034621', 'NkRKwKbL3H', 1, '11-️拉丝芝士番茄鸡肉蔬菜土豆塔｜营养健康早餐-360P 流畅-AVC', 4189464, 'video/20250512/4251034621X7zA6y5VmDbIhDb', 143);
INSERT INTO `video_info_file` VALUES ('p8epVZSU9GdkvpsKzf9R', '4251034621', '87e8jRFlW7', 8, '8-“笑容消失的那一刻，艺术达到了巅峰！”-360P 流畅-AVC', 3703199, 'video/20250513/4251034621RMGKAnIv6BcbrMP', 118);
INSERT INTO `video_info_file` VALUES ('puia9mllaIYOb9pcUiUe', '4251034621', 'xQ9Pa5cHSo', 4, '5-美女跳舞合集5-360P 流畅-AVC', 6446536, 'video/20250512/4251034621oBInVfVwLwPf3iB', 104);
INSERT INTO `video_info_file` VALUES ('QrOq7FRA8GKrAM9dGSLR', '4251034621', '1oT4nR6bGR', 8, '8-css 基础-360P 流畅-HEVC', 37835518, 'video/20250513/4251034621KbEF2mSzdf02UQ5', 677);
INSERT INTO `video_info_file` VALUES ('r2hh3kbF2zTMbOaOZ53a', '4251034621', 'ZB8Cji6ibj', 9, '22-美女跳舞合集22-360P 流畅-AVC', 26382413, 'video/20250512/4251034621Gaqyhcyw87eXgaF', 442);
INSERT INTO `video_info_file` VALUES ('ripwVk1vCodUsyTTv6FM', '4251034621', 'e4HoMiH4fN', 1, '1-搞了一个世界上最小的V8发动机！声音简直了……-360P 流畅-AVC', 14269868, 'video/20250513/4251034621SyELYoVxybkGvqa', 289);
INSERT INTO `video_info_file` VALUES ('RvKaGP1bb6j8cMvuZ0tf', '4251034621', 'xQ9Pa5cHSo', 3, '4-美女跳舞合集4-360P 流畅-AVC', 7604929, 'video/20250512/4251034621E3bZrTzn0prgNrz', 123);
INSERT INTO `video_info_file` VALUES ('RXJE6jq5lXbbbB1iD9gp', '4251034621', 'uGKy6OMd6q', 1, '1-治愈系！姿态被水友怂恿查房西瓜mm：这个听着还挺诱惑的！-360P 流畅-AVC', 14649125, 'video/20250513/4251034621nNZ8hJaxOzC30Rn', 288);
INSERT INTO `video_info_file` VALUES ('S18eh3pe6tmKRinRKiRx', '4251034621', '87e8jRFlW7', 9, '9-“给我站起来，你是个艺术家”-360P 流畅-AVC', 4198996, 'video/20250513/42510346210YC6hrgQeyVxJeR', 114);
INSERT INTO `video_info_file` VALUES ('SCETM9URAaeJTIDlI1BC', '4251034621', 'jbgQn6Essi', 2, '2-揭露戒网瘾学校真相，却遭黑客攻击！谁急了 【Tap纪录片 飞越13号房】-360P 流畅-AVC', 53121063, 'video/20250513/4251034621f6n5kkA4rsiZ1dP', 1271);
INSERT INTO `video_info_file` VALUES ('SG4QEvIsn0wkqTZNj38O', '9382368485', 'zpozVjLSbH', 1, '18-心动的信号：一句话让老爸复活！-360P 流畅-AVC', 8943491, 'video/20250513/9382368485kEdxqDksmaalgyS', 216);
INSERT INTO `video_info_file` VALUES ('SmszkB6oQot9uMDxpN3Y', '4251034621', 'NkRKwKbL3H', 5, '14-地中海鸡肉蔬菜意面汤Minestrone健康一锅端-360P 流畅-AVC', 4274690, 'video/20250512/4251034621AKDZOTUPZtrFPVX', 128);
INSERT INTO `video_info_file` VALUES ('stEVtZV6lxh3sgqb6Xh9', '4251034621', 'NkRKwKbL3H', 7, '16-台湾蒜头鸡汤一锅端暖心暖胃秋冬滋补-360P 流畅-AVC', 2719567, 'video/20250512/4251034621ebzFAgBbE4YT4IO', 83);
INSERT INTO `video_info_file` VALUES ('tchpaPjC9K0hIM8bDTXM', '4251034621', 'xQ9Pa5cHSo', 8, '9-美女跳舞合集9-360P 流畅-AVC', 8723791, 'video/20250512/4251034621mQGvEBVyesnYVsV', 137);
INSERT INTO `video_info_file` VALUES ('TF1tW4ix3K5R3CeUtFu6', '4251034621', 'gLqungy3b9', 2, '2-前方高能⚠️别眨眼！感受耗时15天带来的极致踩点！！！-360P 流畅-AVC', 8916642, 'video/20250513/4251034621BOxanpAuNQwS8UK', 105);
INSERT INTO `video_info_file` VALUES ('TmmIv2LdFaPlB8PnUHT7', '4251034621', 'ZB8Cji6ibj', 10, '23-美女跳舞合集23-360P 流畅-AVC', 8562211, 'video/20250512/4251034621JaVIcFgAJ4lDqXq', 170);
INSERT INTO `video_info_file` VALUES ('tXSXDJuga2V5f6elu0fn', '4251034621', 'gLqungy3b9', 3, '3-【打破次元壁】动漫中那些刻进DNA里无法超越的名场面！！！-360P 流畅-AVC', 15244401, 'video/20250513/4251034621AqY5NeskWHLEGh1', 183);
INSERT INTO `video_info_file` VALUES ('UDjEV4e7zlLlW13oZdID', '4251034621', 'xQ9Pa5cHSo', 1, '2-美女跳舞合集2-360P 流畅-AVC', 14964953, 'video/20250512/4251034621jbAVDUY0bBYUJig', 207);
INSERT INTO `video_info_file` VALUES ('UJc82Ue8ZvaVGIyA0Ph4', '4251034621', '1oT4nR6bGR', 4, '4-4-上线个人网站 - 静态网站部署【Re01从零开始的编程之路】-360P 流畅-HEVC', 60605511, 'video/20250513/4251034621cSZqjY2kSJFupHR', 1220);
INSERT INTO `video_info_file` VALUES ('V2iy5xHhAlZwkov8qQsl', '4251034621', 'tCOgXZ1wee', 9, '9-土耳其双拼船型披萨Pide：菠菜蘑菇芝士&番茄香料鸡肉️-360P 流畅-AVC', 5396883, 'video/20250512/4251034621DOlyWFCYE9c8LqP', 194);
INSERT INTO `video_info_file` VALUES ('VBQfRX0V4oVmKGYMf6No', '4251034621', 'ZB8Cji6ibj', 6, '19-美女跳舞合集19-360P 流畅-AVC', 11941815, 'video/20250512/4251034621wbAu5hQCw17D7Hd', 158);
INSERT INTO `video_info_file` VALUES ('vegkERNu1jCUeIr3FbNF', '4251034621', 'aCUd9QFZHb', 1, '1-星期天胖龙给儿子做个“小炒牛肉”儿子两碗米不够吃，馋坏了-360P 流畅-AVC', 12391208, 'video/20250512/4251034621mkJfI3CyYgW5amr', 261);
INSERT INTO `video_info_file` VALUES ('vLjGxDcIGhOnTyEe03od', '4251034621', 'NkRKwKbL3H', 2, '11-️拉丝芝士番茄鸡肉蔬菜土豆塔｜营养健康早餐-360P 流畅-AVC', 4189464, 'video/20250512/4251034621ud7hvbmEyMcUPj2', 143);
INSERT INTO `video_info_file` VALUES ('VLyC8EqPBYKX7n2xycT8', '4251034621', 'PD7frufJU9', 1, '1-盘点那些有趣的灵魂舞者，有趣的灵魂在一起快乐加倍！-360P 流畅-AVC', 17867301, 'video/20250512/4251034621fCCrgR7VA4I5Uw1', 303);
INSERT INTO `video_info_file` VALUES ('vmj11m3MzV6uHHoQu2mX', '4251034621', 'Cp8BqtkS3u', 1, '1-《反方向的钟》你 为什么不爱我-360P 流畅-AVC', 4941712, 'video/20250513/425103462172boMzExhklLcwV', 112);
INSERT INTO `video_info_file` VALUES ('VzyOY9gpRPdZ7XjOqev5', '4251034621', '1oT4nR6bGR', 9, '9-css布局-360P 流畅-HEVC', 12924884, 'video/20250513/4251034621GUu0DdNcm3NODL6', 504);
INSERT INTO `video_info_file` VALUES ('WhNtSGZRvXpbVYWj4Z0i', '4251034621', 'jbgQn6Essi', 4, '4-年度销量第二的国产美少女单机，为何遭受骂名？-360P 流畅-AVC', 37265867, 'video/20250513/4251034621AObyyDhCAw6SXxB', 924);
INSERT INTO `video_info_file` VALUES ('wW93KggtZ2phvpXmmEpi', '4251034621', 'ZB8Cji6ibj', 4, '17-美女跳舞合集17-360P 流畅-AVC', 37539465, 'video/20250512/4251034621axMsYcnYxI8bYWJ', 494);
INSERT INTO `video_info_file` VALUES ('xQqptTmCcI4F7QrjK8rz', '4251034621', 'KrbLU21GwC', 1, '1-2025年必胜客自助到底值不值？真实测评！-360P 流畅-AVC', 40113220, 'video/20250513/4251034621MPB2tQtKY9HWydN', 699);
INSERT INTO `video_info_file` VALUES ('XySgbiwV7co2yMCi5JeZ', '4251034621', 'ZB8Cji6ibj', 1, '25-美女跳舞合集25-360P 流畅-AVC', 15140720, 'video/20250512/42510346216lz1IalUd914Pn5', 256);
INSERT INTO `video_info_file` VALUES ('Y0IghrDDPA3V0yJ6fKWE', '4251034621', '1oT4nR6bGR', 5, '5-编程软件下载-vscode保姆级教程，node.js、git安装，Re01系列必修部分编程环境配置-360P 流畅-HEVC', 82143076, 'video/20250513/4251034621m2cv002trmlOJR7', 1472);
INSERT INTO `video_info_file` VALUES ('YBm7pAgidXuQSx2tlNks', '4251034621', '87e8jRFlW7', 6, '6-“少年，你要止步于此吗”-360P 流畅-AVC', 4144336, 'video/20250513/4251034621obnJw7JU06u6r5h', 127);
INSERT INTO `video_info_file` VALUES ('yLiYHY43CWgI48Kzr9mr', '4251034621', 'tCOgXZ1wee', 4, '4-北非摩洛哥风香料咖喱鸡肉蔬菜三明治薄荷茶｜营养早餐-360P 流畅-AVC', 3782115, 'video/20250512/4251034621NVn1Z0TZ0Kl6Mxw', 139);
INSERT INTO `video_info_file` VALUES ('zdtCDJ0IunyFfMpzZwfe', '4251034621', 'gLqungy3b9', 7, '7-一刀封神！炭治郎获缘一体验卡，殊死一搏！燃爆！！！-360P 流畅-AVC', 7300591, 'video/20250513/4251034621QGnhTPbGhrzieH2', 162);
INSERT INTO `video_info_file` VALUES ('zhdsOcgpWHjrkoQaxTte', '4251034621', 'tCOgXZ1wee', 3, '3-南洋椰香咖喱蔬菜炖鸡浓郁开胃一锅端-360P 流畅-AVC', 3759891, 'video/20250512/4251034621uNE9KkSTvgOfxwJ', 146);
INSERT INTO `video_info_file` VALUES ('ZM5nGYWSZyDD0cXVQwIB', '4251034621', 'jbgQn6Essi', 1, '1-好评如潮却全员解散的国产游戏 被玩家狂买10w份救活了【Tap纪录片 苍翼混沌效应】-360P 流畅-AVC', 56029206, 'video/20250513/4251034621JIfB2irvbh3mSAx', 1205);
INSERT INTO `video_info_file` VALUES ('zozfWYYN4JQEfkT937Hd', '4251034621', 'gLqungy3b9', 1, '1-这才是属于我们“二十一世纪”的时代！！！-360P 流畅-AVC', 12432521, 'video/20250513/4251034621TjuYnempiFTTQC3', 171);
INSERT INTO `video_info_file` VALUES ('ZXuFyTiI5z7wHv0jlpJa', '4251034621', 'ZIwtmVahtl', 1, '1-姿态好奇查房西瓜妹妹，结果却吓的猛掐自己的人中！-360P 流畅-AVC', 3934645, 'video/20250513/4251034621EcMsmENleJJKQ11', 66);
INSERT INTO `video_info_file` VALUES ('ZZHUJH7TzLxxj8IIPXuL', '4251034621', '87e8jRFlW7', 4, '4-“你想堕落没人拦你，你想出人头地，拦你的人可就多了！”-360P 流畅-AVC', 5552115, 'video/20250513/4251034621UM7in21Mo2YQMuT', 113);

-- ----------------------------
-- Table structure for video_info_file_post
-- ----------------------------
DROP TABLE IF EXISTS `video_info_file_post`;
CREATE TABLE `video_info_file_post`  (
  `file_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '唯一ID',
  `upload_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '上传ID',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `file_index` int NOT NULL COMMENT '文件索引',
  `file_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件名',
  `file_size` bigint NULL DEFAULT NULL COMMENT '文件大小',
  `file_path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件路径',
  `upload_type` tinyint NULL DEFAULT NULL COMMENT '0:无更新 1:有更新',
  `transfer_result` tinyint NULL DEFAULT NULL COMMENT '0:转码中 1:转码成功 2:转码失败',
  `duration` int NULL DEFAULT NULL COMMENT '持续时间（秒）',
  PRIMARY KEY (`file_id`) USING BTREE,
  UNIQUE INDEX `idx_key_upload_id`(`upload_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_video_id`(`video_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '视频文件信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info_file_post
-- ----------------------------
INSERT INTO `video_info_file_post` VALUES ('0d91sS4CTH0Adn9RjhVn', 'LFZzdsHvQMJLqgT', '4251034621', 'ZB8Cji6ibj', 2, '15-美女跳舞合集15-360P 流畅-AVC', 54782896, 'video/20250512/4251034621LFZzdsHvQMJLqgT', 1, 0, 722);
INSERT INTO `video_info_file_post` VALUES ('1VR54SiQRtwGaKTGo5fi', 'xJyTQx52PklrOBJ', '4251034621', 'tCOgXZ1wee', 1, '1-墨西哥辣鸡肉能量碗Chipotle Chicken Burrito Bowl-360P 流畅-AVC', 3842356, 'video/20250512/4251034621xJyTQx52PklrOBJ', 1, 0, 123);
INSERT INTO `video_info_file_post` VALUES ('2kK49rBl42RcuhJlacSv', 'p60CUcHJUVIKW7Y', '4251034621', 'Ww4ntRsAyo', 1, '1-搞笑小品：当林黛玉说话句句都有梗时-360P 流畅-AVC', 5610547, 'video/20250513/4251034621p60CUcHJUVIKW7Y', 1, 0, 142);
INSERT INTO `video_info_file_post` VALUES ('2w9RwGwcIXEtusfczYFP', 'mQxYhSIBpOirZso', '4251034621', '87e8jRFlW7', 3, '3-“少年，又怀疑自己不是主角了吗？”-360P 流畅-AVC', 6614791, 'video/20250513/4251034621mQxYhSIBpOirZso', 1, 0, 86);
INSERT INTO `video_info_file_post` VALUES ('3ADiVoL3siuoW8OE4AwW', 'KMBft4qCcruLITZ', '4251034621', 'ZB8Cji6ibj', 3, '16-美女跳舞合集16-360P 流畅-AVC', 13701630, 'video/20250512/4251034621KMBft4qCcruLITZ', 1, 0, 213);
INSERT INTO `video_info_file_post` VALUES ('4fL6t9Jmk2QxVJDizZEN', 'UqpTcN5gVGjsqYJ', '4251034621', 'jbgQn6Essi', 5, '5-未成年开团买谷，成了不用坐牢的骗钱生意？-360P 流畅-AVC', 30540630, 'video/20250513/4251034621UqpTcN5gVGjsqYJ', 1, 0, 936);
INSERT INTO `video_info_file_post` VALUES ('4LphwFhg68DPGwtDUCWy', 'a9ZjtbE7C3KcQdh', '4251034621', '1oT4nR6bGR', 2, '2-2-有手就会的第一行代码 - 零基础入门 【极简版】【Re01从零开始的编程之路】-360P 流畅-HEVC', 9970930, 'video/20250513/4251034621a9ZjtbE7C3KcQdh', 1, 0, 439);
INSERT INTO `video_info_file_post` VALUES ('4z6q3kSIAQHqJ3BNsdtb', 'gioRgZ3py0nx6I7', '4251034621', 'tCOgXZ1wee', 7, '7-地中海意式青酱鸡肉奶酪玛格丽特三明治&夏日蜜桃罗勒冰茶-360P 流畅-AVC', 2814271, 'video/20250512/4251034621gioRgZ3py0nx6I7', 1, 0, 110);
INSERT INTO `video_info_file_post` VALUES ('5s15rnnnzNcQQtqe13dq', 'vbsjTSM07l4jO3E', '4251034621', '1oT4nR6bGR', 1, '1-1-十分钟学会编程的本质 - 零基础入门 【收藏级】【Re01从零开始的编程之路】-360P 流畅-HEVC', 37051466, 'video/20250513/4251034621vbsjTSM07l4jO3E', 1, 0, 698);
INSERT INTO `video_info_file_post` VALUES ('5UMYNn3VOqrsUANp8SJT', 'gHwBLVW9MKUkcYj', '4251034621', 'tCOgXZ1wee', 6, '6-森林红烩芝士猎人炖鸡超浓郁一锅端️-360P 流畅-AVC', 3696046, 'video/20250512/4251034621gHwBLVW9MKUkcYj', 1, 0, 125);
INSERT INTO `video_info_file_post` VALUES ('6YDZuwt79hRkhyaBBkj8', 'XdnFBQIpEqdQIbP', '4251034621', '1oT4nR6bGR', 6, '6-html 基础-360P 流畅-HEVC', 18069189, 'video/20250513/4251034621XdnFBQIpEqdQIbP', 1, 0, 707);
INSERT INTO `video_info_file_post` VALUES ('7FcvaIH5Phn2EbWW7hZu', 'wK5B1ZnQEjzmFK8', '4251034621', 'OijSwzUfev', 1, 'test2', 4540757, 'video/20250512/4251034621wK5B1ZnQEjzmFK8', 1, 0, 106);
INSERT INTO `video_info_file_post` VALUES ('8LOsMHjJoOtRtg7EO7b7', 'urCeBWeqfAT8rPD', '4251034621', '1oT4nR6bGR', 3, '3-3（升级）十分钟学会写网页-360P 流畅-HEVC', 17194765, 'video/20250513/4251034621urCeBWeqfAT8rPD', 1, 0, 677);
INSERT INTO `video_info_file_post` VALUES ('8OzrEH5kFhWDdQ6K3msB', 'ci71O5PoZrZpPIb', '4251034621', 'tCOgXZ1wee', 5, '5-墨西哥风味鸡肉蔬菜牛油果土豆杯干净饮食减脂美味-360P 流畅-AVC', 2733940, 'video/20250512/4251034621ci71O5PoZrZpPIb', 1, 0, 119);
INSERT INTO `video_info_file_post` VALUES ('8QvHZCSnLoYme2W8NOr8', 'pTTTZw08swOm3UI', '4251034621', 'NkRKwKbL3H', 10, '19-法式巴斯克炖鸡｜健康浓郁一锅端-360P 流畅-AVC', 4324273, 'video/20250512/4251034621pTTTZw08swOm3UI', 1, 0, 119);
INSERT INTO `video_info_file_post` VALUES ('97uF1DPCVheKOQGNFdxc', 'vCgDNwIklA8XG2n', '4251034621', 'aWPIWG62CM', 1, '12-美女跳舞合集12-360P 流畅-AVC', 7892799, 'video/20250512/4251034621vCgDNwIklA8XG2n', 1, 0, 96);
INSERT INTO `video_info_file_post` VALUES ('9JBdcdFXGRmF1ksXRRIR', '1WqeVIx9kiKi1te', '4251034621', 'xQ9Pa5cHSo', 2, '3-美女跳舞合集3-360P 流畅-AVC', 9047247, 'video/20250512/42510346211WqeVIx9kiKi1te', 1, 0, 116);
INSERT INTO `video_info_file_post` VALUES ('aPZXZoLHzhPtNp3bthd8', 'H3bYbAKauDcKJiA', '4251034621', '87e8jRFlW7', 1, '1-“跪下的那一刻，艺术达到了顶峰！”-360P 流畅-AVC', 5196775, 'video/20250513/4251034621H3bYbAKauDcKJiA', 1, 0, 119);
INSERT INTO `video_info_file_post` VALUES ('Axqgg4DyqrQ2rBbZ64Be', 'tmK3WWS9ekPUWPk', '4251034621', 'MtbHeaSZJ3', 2, '2-【4K60FPS】邓紫棋《泡沫》经典情歌神曲！爱就好像是泡沫-360P 流畅-AVC', 11360430, 'video/20250513/4251034621tmK3WWS9ekPUWPk', 1, 0, 266);
INSERT INTO `video_info_file_post` VALUES ('Bb9U4KtdiuoeL5lnVSRA', 'QkknddAX2LxwZjX', '4251034621', 'tCOgXZ1wee', 8, '8-印度风香料酸奶烤鸡腿时蔬健康拼盘-360P 流畅-AVC', 5202093, 'video/20250512/4251034621QkknddAX2LxwZjX', 1, 0, 154);
INSERT INTO `video_info_file_post` VALUES ('bh2tBIj1EPzaKx0BQb07', 'Camjs15i4PdyZ4y', '4251034621', 'NkRKwKbL3H', 9, '18-香煎鸡腿滑蛋贝果三明治+纯正澳白｜复刻Tims同款快手营养早餐-360P 流畅-AVC', 7020706, 'video/20250512/4251034621Camjs15i4PdyZ4y', 1, 0, 146);
INSERT INTO `video_info_file_post` VALUES ('bUNzeTV79ZY0ceiiTjoj', 'ehlwuX4fvkdXyw2', '4251034621', 'gLqungy3b9', 4, '4-“笑死，根本不会呼吸！”-360P 流畅-AVC', 10502926, 'video/20250513/4251034621ehlwuX4fvkdXyw2', 1, 0, 124);
INSERT INTO `video_info_file_post` VALUES ('Cm6D2qyX550gWOTptk26', '48KiUmiiDcCYnbK', '4251034621', 'tCOgXZ1wee', 10, '10-牛奶蔬菜炖鸡&玫瑰冰奶｜超浓郁简单健康一锅端-360P 流畅-AVC', 4227600, 'video/20250512/425103462148KiUmiiDcCYnbK', 1, 0, 152);
INSERT INTO `video_info_file_post` VALUES ('CNPVNNClXBuTHlBs6cDu', 'GFfW9txRSmkLTvl', '4251034621', 'NkRKwKbL3H', 3, '12-春日龙井桂花茶香鸡荠菜马蹄脆笋春卷详细教程-360P 流畅-AVC', 6198225, 'video/20250512/4251034621GFfW9txRSmkLTvl', 1, 0, 188);
INSERT INTO `video_info_file_post` VALUES ('DoVBPpdyEKVzhJL2FDDc', 'R8zIo0O3PU6OW9f', '4251034621', 'xQ9Pa5cHSo', 7, '8-美女跳舞合集8-360P 流畅-AVC', 23272468, 'video/20250512/4251034621R8zIo0O3PU6OW9f', 1, 0, 305);
INSERT INTO `video_info_file_post` VALUES ('dVclVkbFLFu80fJGn7jb', 'QuzmhYvL7CAds52', '4251034621', 'xQ9Pa5cHSo', 9, '10-美女跳舞合集10-360P 流畅-AVC', 10700637, 'video/20250512/4251034621QuzmhYvL7CAds52', 1, 0, 181);
INSERT INTO `video_info_file_post` VALUES ('dxfqlx4Vz0VzOKKJgOHo', 'jyQ0Mz7Y3rJhpAn', '4251034621', '1oT4nR6bGR', 10, '10-CSS Flex 布局：现代网站的主流布局方式【Re01从零开始的编程之路】-360P 流畅-HEVC', 25119525, 'video/20250513/4251034621jyQ0Mz7Y3rJhpAn', 1, 0, 1281);
INSERT INTO `video_info_file_post` VALUES ('eVetRgPR6TCPVZYLYmug', 'nR2HttsI4DOCh0T', '4251034621', 'jbgQn6Essi', 6, '6-国产最大尺度Steam爆款，登顶热销榜靠的不是瑟瑟？【Tap纪录片 苏丹的游戏】-360P 流畅-AVC', 48085582, 'video/20250513/4251034621nR2HttsI4DOCh0T', 1, 0, 1207);
INSERT INTO `video_info_file_post` VALUES ('FbUj8OiKIrKUSJRWBr3g', 'bp1Wm94i4aANtF8', '4251034621', 'ZB8Cji6ibj', 7, '20-美女跳舞合集20-360P 流畅-AVC', 31570442, 'video/20250512/4251034621bp1Wm94i4aANtF8', 1, 0, 395);
INSERT INTO `video_info_file_post` VALUES ('FLZHUnjAMrrUPgpthxg0', 'Sm5Mq3fyhV7nsh4', '4251034621', '87e8jRFlW7', 2, '2-“少年，大胆地往前走吧”-360P 流畅-AVC', 8204079, 'video/20250513/4251034621Sm5Mq3fyhV7nsh4', 1, 0, 225);
INSERT INTO `video_info_file_post` VALUES ('Ft0BNexeFTvEH07Bvd1H', 'bgRkNwfsVOrTOIy', '4251034621', 'xQ9Pa5cHSo', 6, '7-美女跳舞合集7-360P 流畅-AVC', 5633755, 'video/20250512/4251034621bgRkNwfsVOrTOIy', 1, 0, 104);
INSERT INTO `video_info_file_post` VALUES ('G5QpVEh5ph5EfYE90I82', 'oSRDeFrW0TJYtgj', '4251034621', 'GFiH8b6EPx', 1, '1-“我真的爱你，句句不轻易。”我是否是你的《唯一》？-360P 流畅-AVC', 8176157, 'video/20250513/4251034621oSRDeFrW0TJYtgj', 1, 0, 251);
INSERT INTO `video_info_file_post` VALUES ('gtj8XPkVAVgv22qetjzs', 'DBhQIhTpNX5q668', '4251034621', '1oT4nR6bGR', 7, '7-html 实践和图片路径问题-360P 流畅-HEVC', 19019924, 'video/20250513/4251034621DBhQIhTpNX5q668', 1, 0, 362);
INSERT INTO `video_info_file_post` VALUES ('hlrqs3mBAEGx3px2eA0K', 'NHjeKk1ySmQhzXk', '4251034621', '7VXQxGF71W', 1, '1-“每天一遍，防止早恋”-360P 流畅-AVC', 13736058, 'video/20250512/4251034621NHjeKk1ySmQhzXk', 1, 0, 163);
INSERT INTO `video_info_file_post` VALUES ('HpJI2HsAfFZfFVDPg0FB', 'DQ1zRuYxBb91Qfe', '4251034621', 'NkRKwKbL3H', 6, '15-超浓郁法式苹果炖鸡&肉桂苹果红茶圣诞聚会必备-360P 流畅-AVC', 5686201, 'video/20250512/4251034621DQ1zRuYxBb91Qfe', 1, 0, 222);
INSERT INTO `video_info_file_post` VALUES ('hvK1VNMYhkYl6trkwNIC', 'EQ8FogBfVxLn99Z', '4251034621', 'MtbHeaSZJ3', 3, '3-【4K60FPS】邓紫棋经典歌曲集！华语乐坛的创作天后-360P 流畅-AVC', 10431595, 'video/20250513/4251034621EQ8FogBfVxLn99Z', 1, 0, 286);
INSERT INTO `video_info_file_post` VALUES ('iIUZHYOopNVHGEWBn1cL', 'lkd4u8Uko25kXFC', '4251034621', 'jbgQn6Essi', 3, '3-评分9.7却被迫关服？拦着你氪金的离谱手游，能活下去吗？【Tap纪录片 召唤与合成】-360P 流畅-AVC', 38936925, 'video/20250513/4251034621lkd4u8Uko25kXFC', 1, 0, 947);
INSERT INTO `video_info_file_post` VALUES ('IyJk7y3YTOEMhddvstJv', '1EQ82XFRWuRRHF0', '4251034621', 'ZB8Cji6ibj', 8, '21-美女跳舞合集21-360P 流畅-AVC', 14344484, 'video/20250512/42510346211EQ82XFRWuRRHF0', 1, 0, 240);
INSERT INTO `video_info_file_post` VALUES ('j3QwhnP4WqakeLvRzoJB', 'tcgo3I0v3RnQx5S', '4251034621', '87e8jRFlW7', 5, '5-“枪声响起的那一刻，艺术达到了巅峰！”-360P 流畅-AVC', 8511035, 'video/20250513/4251034621tcgo3I0v3RnQx5S', 1, 0, 118);
INSERT INTO `video_info_file_post` VALUES ('K5HtcPqK9jsons4M8vzM', '4XAiudVbd8SCMuJ', '4251034621', 'tCOgXZ1wee', 2, '2-脆皮椒麻鸡排包菜三明治清爽酸辣开胃️-360P 流畅-AVC', 3073734, 'video/20250512/42510346214XAiudVbd8SCMuJ', 1, 0, 112);
INSERT INTO `video_info_file_post` VALUES ('kNtl6ZnktSBm13HGT0hT', 'WuLt6xA2llSGLo3', '4251034621', 'gLqungy3b9', 6, '6-当她裙里拔枪那一刻！世界都惊呆了！！！-360P 流畅-AVC', 13728126, 'video/20250513/4251034621WuLt6xA2llSGLo3', 1, 0, 175);
INSERT INTO `video_info_file_post` VALUES ('kqtvzsMYn1cKKjUkAzGa', 'S4paB9whdX2Ob54', '4251034621', '4BxcvAHJTx', 1, '1-如果你野心勃勃但懒惰？陀思妥耶夫斯基教你，重获心力-360P 流畅-AVC', 40838348, 'video/20250512/4251034621S4paB9whdX2Ob54', 1, 0, 1444);
INSERT INTO `video_info_file_post` VALUES ('kseW4WxOpt8Q9WklewNE', 'qvQI4iwZwja9QN9', '4251034621', 'jbgQn6Essi', 7, '7-今年好评率第一的国产游戏，为什么赚不到钱？-360P 流畅-AVC', 41486364, 'video/20250513/4251034621qvQI4iwZwja9QN9', 1, 0, 1048);
INSERT INTO `video_info_file_post` VALUES ('KUgrPWQGLNxLeaTKWoZO', 'UXGxYQxI2bq01qL', '4251034621', 'xQ9Pa5cHSo', 10, '11-美女跳舞合集11-360P 流畅-AVC', 5447879, 'video/20250512/4251034621UXGxYQxI2bq01qL', 1, 0, 112);
INSERT INTO `video_info_file_post` VALUES ('lAWxt4I46rcu91zcOG7g', '7CQPQlJvEWeqM5p', '4251034621', '87e8jRFlW7', 10, '10-“他跪下的那一刻，艺术达到了顶峰！”-360P 流畅-AVC', 4275313, 'video/20250513/42510346217CQPQlJvEWeqM5p', 1, 0, 130);
INSERT INTO `video_info_file_post` VALUES ('LDKUTktAHXXRXHRgJg2Y', 'Y9pOWQpbtzt7cdS', '4251034621', 'MtbHeaSZJ3', 1, '1-【4K60FPS】邓紫棋《唯一》超好听神曲！你真的懂唯⼀的定义-360P 流畅-AVC', 15550636, 'video/20250513/4251034621Y9pOWQpbtzt7cdS', 1, 0, 252);
INSERT INTO `video_info_file_post` VALUES ('lJN9wzFrUNISAeFeZBSW', 'PqhN8XpDNyWxx5g', '4251034621', 'k39b9mADLl', 8, '18-心动的信号：一句话让老爸复活！-360P 流畅-AVC', 8943491, 'video/20250513/4251034621PqhN8XpDNyWxx5g', 1, 1, 216);
INSERT INTO `video_info_file_post` VALUES ('lREUG6BFY8McPYs6Myjl', 'd2L0WkyW3MnGYIC', '4251034621', 'gLqungy3b9', 5, '5-好家伙...是哪个鬼才教你这样剪视频的？-360P 流畅-AVC', 10536628, 'video/20250513/4251034621d2L0WkyW3MnGYIC', 1, 0, 123);
INSERT INTO `video_info_file_post` VALUES ('lrrsSOnHYResPshRmktn', 'YMEVZgaibNn63WY', '4251034621', 'ZB8Cji6ibj', 5, '18-美女跳舞合集18-360P 流畅-AVC', 19416757, 'video/20250512/4251034621YMEVZgaibNn63WY', 1, 0, 236);
INSERT INTO `video_info_file_post` VALUES ('MArPkI5FKZCWwAjyntWu', 'fvhZvlxpJhbw072', '4251034621', 'NkRKwKbL3H', 4, '13-照烧鸡腿卷心菜沙拉贝果三明治&南瓜溏心蛋温沙拉｜营养早餐 早午餐-360P 流畅-AVC', 4754450, 'video/20250512/4251034621fvhZvlxpJhbw072', 1, 0, 149);
INSERT INTO `video_info_file_post` VALUES ('mTwRJbzMEzSV1KSSYxop', 'By05SbvGajqdCbA', '4251034621', '87e8jRFlW7', 7, '7-“孩子，你可能毁了一幅极美的画”-360P 流畅-AVC', 5500525, 'video/20250513/4251034621By05SbvGajqdCbA', 1, 0, 87);
INSERT INTO `video_info_file_post` VALUES ('okjVUigCHNRkOBXIay4m', 'Zl1yyqOpCmuodBP', '4251034621', 'NkRKwKbL3H', 8, '17-暖呼呼韩式辣炖鸡爪鱼饼锅&超人气蜂巢米酒-360P 流畅-AVC', 5106673, 'video/20250512/4251034621Zl1yyqOpCmuodBP', 1, 0, 153);
INSERT INTO `video_info_file_post` VALUES ('omiAC615SsWrQgaKhmTb', 'rFbquwJYpxVinFq', '4251034621', 'xQ9Pa5cHSo', 5, '6-美女跳舞合集6-360P 流畅-AVC', 10210239, 'video/20250512/4251034621rFbquwJYpxVinFq', 1, 0, 129);
INSERT INTO `video_info_file_post` VALUES ('OS5gMUWSl256YW857V8G', 'X7zA6y5VmDbIhDb', '4251034621', 'NkRKwKbL3H', 1, '11-️拉丝芝士番茄鸡肉蔬菜土豆塔｜营养健康早餐-360P 流畅-AVC', 4189464, 'video/20250512/4251034621X7zA6y5VmDbIhDb', 1, 0, 143);
INSERT INTO `video_info_file_post` VALUES ('p8epVZSU9GdkvpsKzf9R', 'RMGKAnIv6BcbrMP', '4251034621', '87e8jRFlW7', 8, '8-“笑容消失的那一刻，艺术达到了巅峰！”-360P 流畅-AVC', 3703199, 'video/20250513/4251034621RMGKAnIv6BcbrMP', 1, 0, 118);
INSERT INTO `video_info_file_post` VALUES ('puia9mllaIYOb9pcUiUe', 'oBInVfVwLwPf3iB', '4251034621', 'xQ9Pa5cHSo', 4, '5-美女跳舞合集5-360P 流畅-AVC', 6446536, 'video/20250512/4251034621oBInVfVwLwPf3iB', 1, 0, 104);
INSERT INTO `video_info_file_post` VALUES ('QrOq7FRA8GKrAM9dGSLR', 'KbEF2mSzdf02UQ5', '4251034621', '1oT4nR6bGR', 8, '8-css 基础-360P 流畅-HEVC', 37835518, 'video/20250513/4251034621KbEF2mSzdf02UQ5', 1, 0, 677);
INSERT INTO `video_info_file_post` VALUES ('r2hh3kbF2zTMbOaOZ53a', 'Gaqyhcyw87eXgaF', '4251034621', 'ZB8Cji6ibj', 9, '22-美女跳舞合集22-360P 流畅-AVC', 26382413, 'video/20250512/4251034621Gaqyhcyw87eXgaF', 1, 0, 442);
INSERT INTO `video_info_file_post` VALUES ('ripwVk1vCodUsyTTv6FM', 'SyELYoVxybkGvqa', '4251034621', 'e4HoMiH4fN', 1, '1-搞了一个世界上最小的V8发动机！声音简直了……-360P 流畅-AVC', 14269868, 'video/20250513/4251034621SyELYoVxybkGvqa', 1, 0, 289);
INSERT INTO `video_info_file_post` VALUES ('RvKaGP1bb6j8cMvuZ0tf', 'E3bZrTzn0prgNrz', '4251034621', 'xQ9Pa5cHSo', 3, '4-美女跳舞合集4-360P 流畅-AVC', 7604929, 'video/20250512/4251034621E3bZrTzn0prgNrz', 1, 0, 123);
INSERT INTO `video_info_file_post` VALUES ('RXJE6jq5lXbbbB1iD9gp', 'nNZ8hJaxOzC30Rn', '4251034621', 'uGKy6OMd6q', 1, '1-治愈系！姿态被水友怂恿查房西瓜mm：这个听着还挺诱惑的！-360P 流畅-AVC', 14649125, 'video/20250513/4251034621nNZ8hJaxOzC30Rn', 1, 0, 288);
INSERT INTO `video_info_file_post` VALUES ('S18eh3pe6tmKRinRKiRx', '0YC6hrgQeyVxJeR', '4251034621', '87e8jRFlW7', 9, '9-“给我站起来，你是个艺术家”-360P 流畅-AVC', 4198996, 'video/20250513/42510346210YC6hrgQeyVxJeR', 1, 0, 114);
INSERT INTO `video_info_file_post` VALUES ('SCETM9URAaeJTIDlI1BC', 'f6n5kkA4rsiZ1dP', '4251034621', 'jbgQn6Essi', 2, '2-揭露戒网瘾学校真相，却遭黑客攻击！谁急了 【Tap纪录片 飞越13号房】-360P 流畅-AVC', 53121063, 'video/20250513/4251034621f6n5kkA4rsiZ1dP', 1, 0, 1271);
INSERT INTO `video_info_file_post` VALUES ('SG4QEvIsn0wkqTZNj38O', 'kEdxqDksmaalgyS', '9382368485', 'zpozVjLSbH', 1, '18-心动的信号：一句话让老爸复活！-360P 流畅-AVC', 8943491, 'video/20250513/9382368485kEdxqDksmaalgyS', 1, 0, 216);
INSERT INTO `video_info_file_post` VALUES ('SmszkB6oQot9uMDxpN3Y', 'AKDZOTUPZtrFPVX', '4251034621', 'NkRKwKbL3H', 5, '14-地中海鸡肉蔬菜意面汤Minestrone健康一锅端-360P 流畅-AVC', 4274690, 'video/20250512/4251034621AKDZOTUPZtrFPVX', 1, 0, 128);
INSERT INTO `video_info_file_post` VALUES ('stEVtZV6lxh3sgqb6Xh9', 'ebzFAgBbE4YT4IO', '4251034621', 'NkRKwKbL3H', 7, '16-台湾蒜头鸡汤一锅端暖心暖胃秋冬滋补-360P 流畅-AVC', 2719567, 'video/20250512/4251034621ebzFAgBbE4YT4IO', 1, 0, 83);
INSERT INTO `video_info_file_post` VALUES ('tchpaPjC9K0hIM8bDTXM', 'mQGvEBVyesnYVsV', '4251034621', 'xQ9Pa5cHSo', 8, '9-美女跳舞合集9-360P 流畅-AVC', 8723791, 'video/20250512/4251034621mQGvEBVyesnYVsV', 1, 0, 137);
INSERT INTO `video_info_file_post` VALUES ('TF1tW4ix3K5R3CeUtFu6', 'BOxanpAuNQwS8UK', '4251034621', 'gLqungy3b9', 2, '2-前方高能⚠️别眨眼！感受耗时15天带来的极致踩点！！！-360P 流畅-AVC', 8916642, 'video/20250513/4251034621BOxanpAuNQwS8UK', 1, 0, 105);
INSERT INTO `video_info_file_post` VALUES ('TmmIv2LdFaPlB8PnUHT7', 'JaVIcFgAJ4lDqXq', '4251034621', 'ZB8Cji6ibj', 10, '23-美女跳舞合集23-360P 流畅-AVC', 8562211, 'video/20250512/4251034621JaVIcFgAJ4lDqXq', 1, 0, 170);
INSERT INTO `video_info_file_post` VALUES ('tXSXDJuga2V5f6elu0fn', 'AqY5NeskWHLEGh1', '4251034621', 'gLqungy3b9', 3, '3-【打破次元壁】动漫中那些刻进DNA里无法超越的名场面！！！-360P 流畅-AVC', 15244401, 'video/20250513/4251034621AqY5NeskWHLEGh1', 1, 0, 183);
INSERT INTO `video_info_file_post` VALUES ('UDjEV4e7zlLlW13oZdID', 'jbAVDUY0bBYUJig', '4251034621', 'xQ9Pa5cHSo', 1, '2-美女跳舞合集2-360P 流畅-AVC', 14964953, 'video/20250512/4251034621jbAVDUY0bBYUJig', 1, 0, 207);
INSERT INTO `video_info_file_post` VALUES ('UJc82Ue8ZvaVGIyA0Ph4', 'cSZqjY2kSJFupHR', '4251034621', '1oT4nR6bGR', 4, '4-4-上线个人网站 - 静态网站部署【Re01从零开始的编程之路】-360P 流畅-HEVC', 60605511, 'video/20250513/4251034621cSZqjY2kSJFupHR', 1, 0, 1220);
INSERT INTO `video_info_file_post` VALUES ('V2iy5xHhAlZwkov8qQsl', 'DOlyWFCYE9c8LqP', '4251034621', 'tCOgXZ1wee', 9, '9-土耳其双拼船型披萨Pide：菠菜蘑菇芝士&番茄香料鸡肉️-360P 流畅-AVC', 5396883, 'video/20250512/4251034621DOlyWFCYE9c8LqP', 1, 0, 194);
INSERT INTO `video_info_file_post` VALUES ('VBQfRX0V4oVmKGYMf6No', 'wbAu5hQCw17D7Hd', '4251034621', 'ZB8Cji6ibj', 6, '19-美女跳舞合集19-360P 流畅-AVC', 11941815, 'video/20250512/4251034621wbAu5hQCw17D7Hd', 1, 0, 158);
INSERT INTO `video_info_file_post` VALUES ('vegkERNu1jCUeIr3FbNF', 'mkJfI3CyYgW5amr', '4251034621', 'aCUd9QFZHb', 1, '1-星期天胖龙给儿子做个“小炒牛肉”儿子两碗米不够吃，馋坏了-360P 流畅-AVC', 12391208, 'video/20250512/4251034621mkJfI3CyYgW5amr', 1, 0, 261);
INSERT INTO `video_info_file_post` VALUES ('vLjGxDcIGhOnTyEe03od', 'ud7hvbmEyMcUPj2', '4251034621', 'NkRKwKbL3H', 2, '11-️拉丝芝士番茄鸡肉蔬菜土豆塔｜营养健康早餐-360P 流畅-AVC', 4189464, 'video/20250512/4251034621ud7hvbmEyMcUPj2', 1, 0, 143);
INSERT INTO `video_info_file_post` VALUES ('VLyC8EqPBYKX7n2xycT8', 'fCCrgR7VA4I5Uw1', '4251034621', 'PD7frufJU9', 1, '1-盘点那些有趣的灵魂舞者，有趣的灵魂在一起快乐加倍！-360P 流畅-AVC', 17867301, 'video/20250512/4251034621fCCrgR7VA4I5Uw1', 1, 0, 303);
INSERT INTO `video_info_file_post` VALUES ('vmj11m3MzV6uHHoQu2mX', '72boMzExhklLcwV', '4251034621', 'Cp8BqtkS3u', 1, '1-《反方向的钟》你 为什么不爱我-360P 流畅-AVC', 4941712, 'video/20250513/425103462172boMzExhklLcwV', 1, 0, 112);
INSERT INTO `video_info_file_post` VALUES ('VzyOY9gpRPdZ7XjOqev5', 'GUu0DdNcm3NODL6', '4251034621', '1oT4nR6bGR', 9, '9-css布局-360P 流畅-HEVC', 12924884, 'video/20250513/4251034621GUu0DdNcm3NODL6', 1, 0, 504);
INSERT INTO `video_info_file_post` VALUES ('WhNtSGZRvXpbVYWj4Z0i', 'AObyyDhCAw6SXxB', '4251034621', 'jbgQn6Essi', 4, '4-年度销量第二的国产美少女单机，为何遭受骂名？-360P 流畅-AVC', 37265867, 'video/20250513/4251034621AObyyDhCAw6SXxB', 1, 0, 924);
INSERT INTO `video_info_file_post` VALUES ('wW93KggtZ2phvpXmmEpi', 'axMsYcnYxI8bYWJ', '4251034621', 'ZB8Cji6ibj', 4, '17-美女跳舞合集17-360P 流畅-AVC', 37539465, 'video/20250512/4251034621axMsYcnYxI8bYWJ', 1, 0, 494);
INSERT INTO `video_info_file_post` VALUES ('xQqptTmCcI4F7QrjK8rz', 'MPB2tQtKY9HWydN', '4251034621', 'KrbLU21GwC', 1, '1-2025年必胜客自助到底值不值？真实测评！-360P 流畅-AVC', 40113220, 'video/20250513/4251034621MPB2tQtKY9HWydN', 1, 0, 699);
INSERT INTO `video_info_file_post` VALUES ('XySgbiwV7co2yMCi5JeZ', '6lz1IalUd914Pn5', '4251034621', 'ZB8Cji6ibj', 1, '25-美女跳舞合集25-360P 流畅-AVC', 15140720, 'video/20250512/42510346216lz1IalUd914Pn5', 1, 0, 256);
INSERT INTO `video_info_file_post` VALUES ('Y0IghrDDPA3V0yJ6fKWE', 'm2cv002trmlOJR7', '4251034621', '1oT4nR6bGR', 5, '5-编程软件下载-vscode保姆级教程，node.js、git安装，Re01系列必修部分编程环境配置-360P 流畅-HEVC', 82143076, 'video/20250513/4251034621m2cv002trmlOJR7', 1, 0, 1472);
INSERT INTO `video_info_file_post` VALUES ('YBm7pAgidXuQSx2tlNks', 'obnJw7JU06u6r5h', '4251034621', '87e8jRFlW7', 6, '6-“少年，你要止步于此吗”-360P 流畅-AVC', 4144336, 'video/20250513/4251034621obnJw7JU06u6r5h', 1, 0, 127);
INSERT INTO `video_info_file_post` VALUES ('yLiYHY43CWgI48Kzr9mr', 'NVn1Z0TZ0Kl6Mxw', '4251034621', 'tCOgXZ1wee', 4, '4-北非摩洛哥风香料咖喱鸡肉蔬菜三明治薄荷茶｜营养早餐-360P 流畅-AVC', 3782115, 'video/20250512/4251034621NVn1Z0TZ0Kl6Mxw', 1, 0, 139);
INSERT INTO `video_info_file_post` VALUES ('YplmjGfPxXUSXQH4LJ98', 'EMdGn8aStMWpn2T', '4251034621', 'O5NIxzgVW7', 1, '1-2025年必胜客自助到底值不值？真实测评！-360P 流畅-AVC', 40113220, 'video/20250513/4251034621EMdGn8aStMWpn2T', 1, 1, 699);
INSERT INTO `video_info_file_post` VALUES ('zdtCDJ0IunyFfMpzZwfe', 'QGnhTPbGhrzieH2', '4251034621', 'gLqungy3b9', 7, '7-一刀封神！炭治郎获缘一体验卡，殊死一搏！燃爆！！！-360P 流畅-AVC', 7300591, 'video/20250513/4251034621QGnhTPbGhrzieH2', 1, 0, 162);
INSERT INTO `video_info_file_post` VALUES ('zhdsOcgpWHjrkoQaxTte', 'uNE9KkSTvgOfxwJ', '4251034621', 'tCOgXZ1wee', 3, '3-南洋椰香咖喱蔬菜炖鸡浓郁开胃一锅端-360P 流畅-AVC', 3759891, 'video/20250512/4251034621uNE9KkSTvgOfxwJ', 1, 0, 146);
INSERT INTO `video_info_file_post` VALUES ('ZM5nGYWSZyDD0cXVQwIB', 'JIfB2irvbh3mSAx', '4251034621', 'jbgQn6Essi', 1, '1-好评如潮却全员解散的国产游戏 被玩家狂买10w份救活了【Tap纪录片 苍翼混沌效应】-360P 流畅-AVC', 56029206, 'video/20250513/4251034621JIfB2irvbh3mSAx', 1, 0, 1205);
INSERT INTO `video_info_file_post` VALUES ('zozfWYYN4JQEfkT937Hd', 'TjuYnempiFTTQC3', '4251034621', 'gLqungy3b9', 1, '1-这才是属于我们“二十一世纪”的时代！！！-360P 流畅-AVC', 12432521, 'video/20250513/4251034621TjuYnempiFTTQC3', 1, 0, 171);
INSERT INTO `video_info_file_post` VALUES ('ZXuFyTiI5z7wHv0jlpJa', 'EcMsmENleJJKQ11', '4251034621', 'ZIwtmVahtl', 1, '1-姿态好奇查房西瓜妹妹，结果却吓的猛掐自己的人中！-360P 流畅-AVC', 3934645, 'video/20250513/4251034621EcMsmENleJJKQ11', 1, 0, 66);
INSERT INTO `video_info_file_post` VALUES ('ZZHUJH7TzLxxj8IIPXuL', 'UM7in21Mo2YQMuT', '4251034621', '87e8jRFlW7', 4, '4-“你想堕落没人拦你，你想出人头地，拦你的人可就多了！”-360P 流畅-AVC', 5552115, 'video/20250513/4251034621UM7in21Mo2YQMuT', 1, 0, 113);

-- ----------------------------
-- Table structure for video_info_post
-- ----------------------------
DROP TABLE IF EXISTS `video_info_post`;
CREATE TABLE `video_info_post`  (
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '视频ID',
  `video_cover` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频封面',
  `video_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频名称',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `last_update_time` datetime NOT NULL COMMENT '最后更新时间',
  `p_category_id` int NOT NULL COMMENT '父级分类ID',
  `category_id` int NULL DEFAULT NULL COMMENT '分类ID',
  `status` tinyint(1) NOT NULL COMMENT '0:转码中 1:转码失败 2:待审核 3:审核成功 4:审核失败',
  `post_type` tinyint NOT NULL COMMENT '0:自制作 1:转载',
  `origin_info` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '源资源说明',
  `tags` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签',
  `introduction` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '简介',
  `interaction` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '互动设置',
  `duration` int NULL DEFAULT NULL COMMENT '持续时间（秒）',
  PRIMARY KEY (`video_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_pcategory_id`(`p_category_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '视频信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info_post
-- ----------------------------
INSERT INTO `video_info_post` VALUES ('1oT4nR6bGR', 'cover/20250513/RkLFgQfmBTEo8PnrHIpMqoqGGPlNjs.png', '十分钟学会编程的本质 - 零基础入门 【收藏级】【Re01从零开始的编程之路】-360P 流畅-HEVC', '4251034621', '2025-05-13 00:14:16', '2025-05-13 00:14:16', 19, 39, 3, 0, NULL, '编程', NULL, NULL, 8037);
INSERT INTO `video_info_post` VALUES ('4BxcvAHJTx', 'cover/20250512/UqoElOmyxk8ZG049WKIKcGRPxdWlpA.png', '如果你野心勃勃但懒惰？陀思妥耶夫斯基教你，重获心力-360P 流畅-AVC', '4251034621', '2025-05-12 23:04:05', '2025-05-12 23:04:05', 27, NULL, 3, 0, NULL, '人生', NULL, NULL, 1444);
INSERT INTO `video_info_post` VALUES ('7VXQxGF71W', 'cover/20250512/SB9vFTIRhzslq1K0azAohcoeEH9xkk.png', '“每天一遍，防止早恋”-360P 流畅-AVC', '4251034621', '2025-05-12 22:55:05', '2025-05-12 22:55:05', 32, NULL, 3, 0, NULL, '美女,早恋', NULL, NULL, 163);
INSERT INTO `video_info_post` VALUES ('87e8jRFlW7', 'cover/20250513/WoRhrwIsJ1pqoFnvKh6GTVoe2DiNax.png', '“跪下的那一刻，艺术达到了顶峰！”-360P 流畅-AVC', '4251034621', '2025-05-13 00:34:38', '2025-05-13 00:34:38', 27, NULL, 3, 0, NULL, '知识', NULL, NULL, 1237);
INSERT INTO `video_info_post` VALUES ('aCUd9QFZHb', 'cover/20250512/RqsKy87AAaTnPICZChaieRXJkTDsp6.png', '1-星期天胖龙给儿子做个“小炒牛肉”儿子两碗米不够吃，馋坏了-360P 流畅-AVC', '4251034621', '2025-05-12 22:29:25', '2025-05-12 22:29:25', 22, NULL, 3, 0, NULL, '干饭', '胖龙', NULL, 261);
INSERT INTO `video_info_post` VALUES ('aWPIWG62CM', 'cover/20250512/p1u1UlC5ree8FbWVjBrsJ8OTcI3mrO.png', '美女跳舞视频-360P 流畅-AVC', '4251034621', '2025-05-12 23:00:08', '2025-05-12 23:00:08', 21, NULL, 3, 0, NULL, '美女', NULL, NULL, 96);
INSERT INTO `video_info_post` VALUES ('Cp8BqtkS3u', 'cover/20250513/2ge2e7v3mY5PPfwnUsMPrHAg3ctU68.png', '《反方向的钟》你 为什么不爱我-360P 流畅-AVC', '4251034621', '2025-05-13 00:31:31', '2025-05-13 00:31:31', 24, NULL, 3, 0, NULL, '反方向的钟', NULL, NULL, 112);
INSERT INTO `video_info_post` VALUES ('e4HoMiH4fN', 'cover/20250513/mkh8n5Oh2mEhhBCmSCQ6bdtIQMOUOh.png', '搞了一个世界上最小的V8发动机！声音简直了……-360P 流畅-AVC', '4251034621', '2025-05-13 00:13:32', '2025-05-13 00:13:32', 34, NULL, 3, 0, NULL, '科技', NULL, NULL, 289);
INSERT INTO `video_info_post` VALUES ('GFiH8b6EPx', 'cover/20250513/BMGrr5dWKt578XklxHYNOuki8bnguh.png', '”我真的爱你，句句不轻易。”我是否是你的《唯一》？-360P 流畅-AVC', '4251034621', '2025-05-13 00:32:40', '2025-05-13 00:32:40', 24, NULL, 3, 0, NULL, '唯一', NULL, NULL, 251);
INSERT INTO `video_info_post` VALUES ('gLqungy3b9', 'cover/20250513/okUnS7jFRCylgWRT2EmL5vCHbeNiXq.png', '这才是属于我们“二十一世纪”的时代！！！-360P 流畅-AVC', '4251034621', '2025-05-13 00:35:39', '2025-05-13 00:35:39', 25, NULL, 3, 0, NULL, '剪辑', NULL, NULL, 1043);
INSERT INTO `video_info_post` VALUES ('jbgQn6Essi', 'cover/20250513/c8Tf7jOCdhXZpH5vtzVWdyi33MTqE3.png', '1-好评如潮却全员解散的国产游戏 被玩家狂买10w份救活了【Tap纪录片 苍翼混沌效应】-360P 流畅-AVC', '4251034621', '2025-05-13 00:13:07', '2025-05-13 00:13:07', 38, NULL, 3, 0, NULL, '游戏', NULL, NULL, 7538);
INSERT INTO `video_info_post` VALUES ('KrbLU21GwC', 'cover/20250513/mROPhng1SiQ4gBRkE2bu0Us386eSXQ.png', '2025年必胜客自助到底值不值？真实测评！-360P 流畅-AVC', '4251034621', '2025-05-13 00:29:03', '2025-05-13 00:29:03', 22, NULL, 3, 0, NULL, '美食', NULL, NULL, 699);
INSERT INTO `video_info_post` VALUES ('MtbHeaSZJ3', 'cover/20250513/tmq0OtJArYeIBM6n3pd7D2PLOdrgCp.png', '【4K60FPS】邓紫棋《唯一》超好听神曲！你真的懂唯⼀的定义-360P 流畅-AVC', '4251034621', '2025-05-13 00:09:24', '2025-05-13 00:09:24', 24, NULL, 3, 0, NULL, '唯一,邓紫棋', NULL, NULL, 804);
INSERT INTO `video_info_post` VALUES ('NkRKwKbL3H', 'cover/20250512/Fu2lha0QwlAFd67IL0FS66M9pGseMw.png', '拉丝芝士番茄鸡肉蔬菜土豆塔｜营养健康早餐-360P 流畅-AVC', '4251034621', '2025-05-12 22:24:45', '2025-05-12 22:24:45', 22, NULL, 3, 0, NULL, '美食', '美食', NULL, 1474);
INSERT INTO `video_info_post` VALUES ('OijSwzUfev', 'cover/20250512/P3YdzJ4FafRHyslwWAwYr3mD73OaOZ.png', '【搞笑发布】张飞', '4251034621', '2025-05-12 22:05:44', '2025-05-12 22:05:44', 28, NULL, 3, 0, NULL, '搞笑', '搞笑视频', NULL, 106);
INSERT INTO `video_info_post` VALUES ('PD7frufJU9', 'cover/20250512/Y3I0BadbXsgNOouX31eTD1HgKCcV6b.png', '盘点那些有趣的灵魂舞者，有趣的灵魂在一起快乐加倍！-360P 流畅-AVC', '4251034621', '2025-05-12 22:48:29', '2025-05-12 22:48:29', 32, NULL, 3, 0, NULL, '美女,舞蹈', NULL, NULL, 303);
INSERT INTO `video_info_post` VALUES ('tCOgXZ1wee', 'cover/20250512/yiY2LCRAsUQWpbZTQ7CduH1J9E4vz6.png', '墨西哥辣鸡肉能量碗Chipotle Chicken Burrito Bowl-360P 流畅-AVC', '4251034621', '2025-05-12 22:23:01', '2025-05-12 22:23:01', 22, NULL, 3, 0, NULL, '美食', '美食素材', NULL, 1374);
INSERT INTO `video_info_post` VALUES ('uGKy6OMd6q', 'cover/20250513/4fsEjzdmrNgrF7ufvP5J38bFb0cIpF.png', '治愈系！姿态被水友怂恿查房西瓜mm：这个听着还挺诱惑的！-360P 流畅-AVC', '4251034621', '2025-05-13 00:38:35', '2025-05-13 00:38:35', 28, NULL, 3, 0, NULL, '姿态,游戏', NULL, NULL, 288);
INSERT INTO `video_info_post` VALUES ('Ww4ntRsAyo', 'cover/20250513/HvQzAqPbVQ9iy1YbWKGjXGa2qvJJIC.png', '搞笑小品：当林黛玉说话句句都有梗时-360P 流畅-AVC', '4251034621', '2025-05-13 00:27:58', '2025-05-13 00:27:58', 28, NULL, 3, 0, NULL, '小品,搞笑', NULL, NULL, 142);
INSERT INTO `video_info_post` VALUES ('xQ9Pa5cHSo', 'cover/20250512/LGPh3sVxR0Yfk8aXwX7vR6CBeGadRz.png', '美女跳舞合集-360P 流畅-AVC', '4251034621', '2025-05-12 22:56:45', '2025-05-12 22:56:45', 32, NULL, 3, 0, NULL, '美女,跳舞', NULL, NULL, 1518);
INSERT INTO `video_info_post` VALUES ('ZB8Cji6ibj', 'cover/20250512/utCs55eWyZGzOEEDFntrIBQxZEnijV.png', '美女甜心跳舞-360P 流畅-AVC', '4251034621', '2025-05-12 22:58:47', '2025-05-12 22:58:47', 32, NULL, 3, 0, NULL, '美女', NULL, NULL, 3326);
INSERT INTO `video_info_post` VALUES ('ZIwtmVahtl', 'cover/20250513/Y0Cid9w5zUeYf9dkv2FdOFGSggGawU.png', '姿态好奇查房西瓜妹妹，结果却吓的猛掐自己的人中！-360P 流畅-AVC', '4251034621', '2025-05-13 00:38:56', '2025-05-13 00:38:56', 28, NULL, 3, 0, NULL, '游戏', NULL, NULL, 66);
INSERT INTO `video_info_post` VALUES ('zpozVjLSbH', 'cover/20250513/qsrkcrD3VZwnJlNx4u0o2Ne1d1AmV3.png', '1-搞笑小品：当林黛玉说话句句都有梗时-360P 流畅-AVC', '9382368485', '2025-05-13 09:32:15', '2025-05-13 09:32:15', 28, NULL, 3, 0, NULL, '小品', '这是一个搞笑的小品', NULL, 216);

-- ----------------------------
-- Table structure for video_play_history
-- ----------------------------
DROP TABLE IF EXISTS `video_play_history`;
CREATE TABLE `video_play_history`  (
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '视频ID',
  `file_index` int NOT NULL COMMENT '文件索引',
  `last_update_time` datetime NOT NULL COMMENT '最后更新时间',
  PRIMARY KEY (`user_id`(4), `video_id`) USING BTREE,
  INDEX `idx_video_id`(`video_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '视频播放历史' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_play_history
-- ----------------------------
INSERT INTO `video_play_history` VALUES ('4251034621', '1oT4nR6bGR', 3, '2025-05-13 00:23:39');
INSERT INTO `video_play_history` VALUES ('4251034621', '4BxcvAHJTx', 1, '2025-05-15 16:15:23');
INSERT INTO `video_play_history` VALUES ('4251034621', 'aWPIWG62CM', 1, '2025-05-12 23:01:03');
INSERT INTO `video_play_history` VALUES ('4251034621', 'NkRKwKbL3H', 10, '2025-05-13 00:10:35');
INSERT INTO `video_play_history` VALUES ('4251034621', 'OijSwzUfev', 1, '2025-05-12 22:09:19');
INSERT INTO `video_play_history` VALUES ('4251034621', 'PD7frufJU9', 1, '2025-05-12 22:50:55');
INSERT INTO `video_play_history` VALUES ('4251034621', 'ZB8Cji6ibj', 1, '2025-05-13 00:36:12');
INSERT INTO `video_play_history` VALUES ('4251034621', 'ZIwtmVahtl', 1, '2025-05-14 15:21:33');
INSERT INTO `video_play_history` VALUES ('9382368485', '4BxcvAHJTx', 1, '2025-05-14 10:42:46');
INSERT INTO `video_play_history` VALUES ('9382368485', '7VXQxGF71W', 1, '2025-05-14 14:09:54');
INSERT INTO `video_play_history` VALUES ('9382368485', 'Cp8BqtkS3u', 1, '2025-05-14 10:37:38');
INSERT INTO `video_play_history` VALUES ('9382368485', 'MtbHeaSZJ3', 1, '2025-05-14 14:24:42');
INSERT INTO `video_play_history` VALUES ('9382368485', 'ZB8Cji6ibj', 1, '2025-05-13 09:10:34');
INSERT INTO `video_play_history` VALUES ('9382368485', 'ZIwtmVahtl', 1, '2025-05-14 11:14:02');
INSERT INTO `video_play_history` VALUES ('9382368485', 'zpozVjLSbH', 1, '2025-05-13 09:46:42');

SET FOREIGN_KEY_CHECKS = 1;
