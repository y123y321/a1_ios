//
//  Config.h
//  Saving
//
//  Created by Lee on 2021/7/14.
//

#ifndef Config_h
#define Config_h


typedef NS_ENUM(NSInteger, YZEGradientType) {
    YZEGradientTypeLeftToRight,
    YZEGradientTypeTopToBottom,
    YZEGradientTypeLeftTopToRightBottom,
    YZEGradientTypeLeftBottomToRightTop
};

//                             文件缓存路径
//首页缓存的Cache
#define kAppCache @"kAppCache"
#define kHomeTabCache @"kHomeTabCache"
#define kHomeKaiHeiTabCache @"kHomeKaiHeiTabCache"
#define kDianTaiTabCache @"kDianTaiTabCache"
#define kUserModelCache @"kUserModelCache"


#define kHMD(string) [NSString stringWithCString:string encoding:NSUTF8StringEncoding]

#define IMAGE_CDN_PATH @"https://tiantong-1308395744.image.myqcloud.com"


#define kPRODUCTNAME @"派对"

#define kVOICEAPPLE @"BPOURAPPLE"

#define kFemale @"female"

#define kMale @"male"

#define kPushData kHMD("msg_push_data")


#define qyParm_MCOFriendInstructionPtotocol kHMD("app/basic/friendRoomRule")

#define qyParm_MCOBattleInstructionPtotocol kHMD("app/basic/teamBattlesRoomRule")

#define qyParm_MCORegistPtotocol kHMD("agreement/:app_flg/register_rule.html")

#define qyParm_MCOPrivacyPtotocol kHMD("agreement/:app_flg/privacy_rule.html")

#define qyParm_MCOSDKPtotocol kHMD("agreement/:app_flg/sdk_collect_info.html")

#define qyParm_MCOCollectInfoPtotocol kHMD("agreement/:app_flg/app_collect_info.html")


#define qyParm_MCODynamicPtotocol kHMD("agreement/:app_flg/posts_rule.html")

#define qyParm_MCORechargePtotocol kHMD("agreement/:app_flg/recharge_rule.html")

#define qyParm_MCODotPtotocol kHMD("agreement/:app_flg/exchange_rule.html")

#define qyParm_MCOTeenagerPlanProtocol kHMD("agreement/:app_flg/teenagers_rule.html")

#define qyParm_MCOWalletPtotocol kHMD("agreement/:app_flg/coin_rule.html")

#define qyParm_YZCerPtotocol kHMD("kv/technician_check_remark")

#define qyParm_YZLiveCerPtotocol kHMD("user/applyForAnchor/")

#define qyParm_MCORedEnvelopeRule kHMD("agreement/:app_flg/red_envelope.html")

#define qyParm_MCOUserCerPtotocol kHMD("agreement/:app_flg/user_certification_rule.html")

#define qyParm_MCOUpLeaderPtotocol kHMD("agreement/:app_flg/music_leader_rule.html")


#define qyParm_MCOPhoneLogin kHMD("account/login/index")

#define qyParm_kLogoutAccount kHMD("account/logout/index")

#define qyParm_MCOUserUpdateInfo kHMD("user/profile/update")

#define qyParm_MCOBasicBanner kHMD("app/basic/carousel")

#define qyParm_MCOHomeCategory kHMD("live/room/index")

#define qyParm_MCOSearchPlay kHMD("technician/user/search")

#define qyParm_MCOSelfUserInfo kHMD("user/profile/index")

#define qyParm_MCOSelfUserDetailInfo kHMD("user/profile/editInfo")

#define qyParm_MCOEditVoiceWord kHMD("user/profile/voiceWord")

#define qyParm_MCORoomSettingInfo kHMD("live/room/setting")

#define qyParm_MCOSelectBase kHMD("user/profile/select")

#define qyParm_MCOConfigInfo kHMD("app/basic/config")

#define qyParm_MCOUserList kHMD("user/user/list")

#define qyParm_MCORoomEnter kHMD("live/room/enter")

#define qyParm_MCOSKillEnter kHMD("technician/skill/list")

#define qyParm_MCOSKillMyInfo kHMD("technician/user/myInfo")

#define qyParm_MCOSKillUserList kHMD("technician/user/index")

#define qyParm_MCOSKillHomeCategoryList kHMD("technician/skill/index")

#define qyParm_MCOSKillCategoryUserList kHMD("technician/user/list")

#define qyParm_MCOSKillCategoryUserfilterCondition kHMD("technician/user/filterCondition")

#define qyParm_MCOSKillCategoryUserDetail kHMD("technician/user/detail")

#define qyParm_MCOSKillCategoryUserEvaluate kHMD("technician/user/evaluate")

#define qyParm_MCOTechnicianOrderAccept kHMD("technician/order/accept")

#define qyParm_MCOTechnicianOrderRefuse kHMD("technician/order/refuse")

#define qyParm_MCOTechnicianOrderSendStart kHMD("technician/order/sendStart")

#define qyParm_MCOTechnicianOrderAcceptStart kHMD("technician/order/acceptStart")

#define qyParm_MCOTechnicianOrderRefuseStart kHMD("technician/order/refuseStart")

#define qyParm_MCOTechnicianOrderAcceptRefund kHMD("technician/order/acceptRefund")

#define qyParm_MCOTechnicianOrderCancelRefund kHMD("technician/order/cancelRefund")

#define qyParm_MCOTechnicianOrderConfirmFinish kHMD("technician/order/confirmFinish")

#define qyParm_MCOTechnicianOrderAccounting kHMD("technician/order/accounting")

#define qyParm_MCOTechnicianMyList kHMD("technician/user/myTechnicianList")

#define qyParm_MCOTechnicianSkillAll kHMD("technician/skill/all")

#define qyParm_MCORoomInfoNotification kHMD("YZERoomInfoNotification")

#define qyParm_MCOUpdateRoomInfoNotification kHMD("YZEUpdateRoomInfoNotification")

#define qyParm_MCOResetRoomSuccessNotification kHMD("YZEResetRoomSuccessNotification")

#define qyParm_MCOUpdateNoticeSuccessNotification kHMD("YZEUpdateNoticeSuccessNotification")

#define qyParm_MCOJoinRoomNotification kHMD("YZEJoinRoomNotification")

#define qyParm_MCOLeaveRoomNotification kHMD("YZELeaveRoomNotification")

#define qyParm_MCOEnterHostSeatNotification kHMD("YZEEnterHostSeatNotification")

#define qyParm_MCOLeaveHostSeatNotification kHMD("YZELeaveHostSeatNotification")

#define qyParm_MCOEnterNoramlSeatNotification kHMD("YZEEnterNoramlSeatNotification")

#define qyParm_MCOPersonSeatChangeNotification kHMD("qyParm_MCOPersonSeatChangeNotification")

#define qyParm_MCOLeaveNormalSeatNotification kHMD("YZELeaveNormalSeatNotification")

#define qyParm_MCOChangeSeatNotification kHMD("YZEChangeSeatNotification")

#define qyParm_MCOEnterSeatQueueNotification kHMD("YZEEnterSeatQueueNotification")

#define qyParm_MCOLeaveSeatQueueNotification kHMD("YZELeaveSeatQueueNotification")

#define qyParm_MCOClearSeatQueueNotification kHMD("YZEClearSeatQueueNotification")


#define qyParm_MCOChangeSeatMicStatusNotification kHMD("YZEChangeSeatMicStatusNotification")

#define qyParm_MCOProhibitTalkNotification kHMD("YZEProhibitTalkNotification")

#define qyParm_MCOCancelProhibitTalkNotification kHMD("YZECancelProhibitTalkNotification")

#define qyParm_MCOKickOutRoomNotification kHMD("YZEKickOutRoomNotification")

#define qyParm_MCOSeatUserChangeInfoNotification kHMD("YZESeatUserChangeInfoNotification")

#define qyParm_MCOOpenOrCloseSeatNotification kHMD("YZEOpenOrCloseSeatNotification")

#define qyParm_MCOSeatRippleNotification kHMD("YZESeatRippleNotification")

#define qyParm_XZHideRippleNotification kHMD("XZHideRippleNotification")

#define qyParm_MCORoomAddAdminNotification kHMD("YZERoomAddAdminNotification")

#define qyParm_MCORoomCancelAdminNotification kHMD("YZERoomCancelAdminNotification")

#define qyParm_MCORoomSendGiftNotification kHMD("YZERoomSendGiftNotification")
#define qyParm_MCORoomSendGiftNotification2 kHMD("YZERoomSendGiftNotification2")

#define YZERoomSendGiftNotification2 kHMD("YZERoomSendGiftNotification2")

#define YZERoomSendGiftNotification3 kHMD("YZERoomSendGiftNotification3")

#define qyParm_MCORoomMusicSendGiftNotification kHMD("YZERoomMusicSendGiftNotification")


#define qyParm_MCORoomCollectionNotification kHMD("YZERoomCollectionNotification")


#define qyParm_MCOInviteOnSeatNotification kHMD("YZEInviteOnSeatNotification")

#define qyParm_MCORefreshIntimacyNotification kHMD("qyParm_MCORefreshIntimacyNotification")

#define qyParm_MCORefreshPatterTimeNotification kHMD("qyParm_MCORefreshPatterTimeNotification")

#define qyParm_MCORefreshSaleTimeNotification kHMD("qyParm_MCORefreshSaleTimeNotification")


#define qyParm_MCORoomPublicMessageNotification kHMD("YZERoomPublicMessageNotification")

#define qyParm_MCORoomPublicMessageDrawLotsNotification kHMD("qyParm_MCORoomPublicMessageDrawLotsNotification")


#define qyParm_MCORoomForbiddenNotification kHMD("YZERoomForbiddenNotification")

#define qyParm_MCORoomBeInvitedNotification kHMD("YZERoomBeInvitedNotification")

#define qyParm_MCORoomSeatEmoticonNotification kHMD("YZERoomSeatEmoticonNotification")

#define qyParm_MCORoomCancelBlackNotification kHMD("YZERoomCancelBlackNotification")

#define qyParm_MCOMusicPlayerDidFinishPlayingNotification kHMD("YZEMusicPlayerDidFinishPlayingNotification")

#define qyParm_MCORechargeCoinSuccessNotification kHMD("YZERechargeCoinSuccessNotification")

#define qyParm_MCOPrivateChatSendByOtherSuccessNotification kHMD("YZEPrivateChatSendByOtherSuccessNotification")

#define qyParm_MCOPrivateChatSendBySelfSuccessNotification kHMD("YZEPrivateChatSendBySelfSuccessNotification")

#define qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification kHMD("YZESendBySelfNotInPrivateChatSuccessNotification")

#define qyParm_MCOSystemMessageNotification kHMD("YZESystemMessageNotification")

#define qyParm_MCOSystemAnnounceNotification kHMD("YZESystemAnnounceNotification")

#define qyParm_MCOInteractMessageNotification kHMD("YZEInteractMessageNotification")

#define qyParm_MCODynamicMessageNotification kHMD("YZEDynamicMessageNotification")

#define qyParm_MCOMessageDeletedByServiceNotification kHMD("YZEMessageDeletedByServiceNotification")

#define qyParm_MCOTabBarClickMessageVCNotification kHMD("YZETabBarClickMessageVCNotification")


#define qyParm_MCOCloseRoomNotification kHMD("YZECloseRoomNotification")


#define qyParm_MCOUserNotInRoomNotification kHMD("YZEUserNotInRoomNotification")

#define qyParm_MCOVoiceRoomPrivateChatListHideNotification kHMD("YZEVoiceRoomPrivateChatListHideNotification")

#define qyParm_MCOVoiceRoomSuperGiftNotification kHMD("YZEVoiceRoomSuperGiftNotification")


#define qyParm_MCOVoiceRoomCountDownNotification kHMD("YZEVoiceRoomCountDownNotification")

#define qyParm_MCOVoiceRoomClearSeatHoneyNotification kHMD("YZEVoiceRoomClearSeatHoneyNotification")


#define qyParm_MCOVoiceRoomGameInfoGiftNotification kHMD("qyParm_MCOVoiceRoomGameInfoGiftNotification")


#define qyParm_MCOVoiceRoomTimerNotification kHMD("YZEVoiceRoomTimerNotification")

#define qyParm_MCOVoiceRoomBatchLevelRoomSeatNotification kHMD("YZEVoiceRoomBatchLevelRoomSeatNotification")

#define qyParm_MCOVoiceRoomBatchChangeRoomSeatNotification kHMD("qyParm_MCOVoiceRoomBatchChangeRoomSeatNotification")

#define qyParm_MCOVoiceRoomBidingBatchChangeRoomSeatNotification kHMD("qyParm_MCOVoiceRoomBidingBatchChangeRoomSeatNotification")


#define qyParm_MCOVoiceRoomNextStepNotification kHMD("YZEVoiceRoomNextStepNotification")

#define qyParm_MCOVoiceRoomBidingConfigSetNotification kHMD("qyParm_MCOVoiceRoomBidingConfigSetNotification")


#define qyParm_MCOVoiceRoomBidingBindingInfoNotification kHMD("qyParm_MCOVoiceRoomBidingBindingInfoNotification")

#define qyParm_MCOVoiceRoomBidingApplyQuitNotification kHMD("qyParm_MCOVoiceRoomBidingApplyQuitNotification")

#define qyParm_MCOVoiceRoomBidingRefuseQuitNotification kHMD("qyParm_MCOVoiceRoomBidingRefuseQuitNotification")


#define qyParm_MCOVoiceRoomPattedBindingInfoNotification kHMD("qyParm_MCOVoiceRoomPattedBindingInfoNotification")

#define qyParm_MCOVoiceRoomHostSelectionRelationshipNotification kHMD("qyParm_MCOVoiceRoomHostSelectionRelationshipNotification")

#define qyParm_MCOVoiceRoomChangePattedStepNotification kHMD("YZEVoiceRoomChangePattedStepNotification")

#define qyParm_MCOVoiceRoomChooseCoupleNotification kHMD("YZEVoiceRoomChooseCoupleNotification")

#define qyParm_MCOVoiceRoomAnnounceDatingResultNotification kHMD("YZEVoiceRoomAnnounceDatingResultNotification")

#define qyParm_MCOVoiceRoomAnnounceBattleResultNotification kHMD("YZEVoiceRoomAnnounceBattleResultNotification")

#define qyParm_MCOVoiceRoomDoNotFollowNotification kHMD("YZEVoiceRoomDoNotFollowNotification")

#define qyParm_MCOVoiceRoomFollowRoomSuccessNotification kHMD("YZEVoiceRoomFollowRoomSuccessNotification")

#define qyParm_MCOVoiceRoomCancelFollowRoomNotification kHMD("YZEVoiceRoomCancelFollowRoomNotification")

#define qyParm_MCOFollowUserSuccessNotification kHMD("YZEFollowUserSuccessNotification")

#define qyParm_MCOCancelFollowUserNotification kHMD("YZECancelFollowUserNotification")

#define qyParm_MCOPrivateChatNoticeGiftNotification kHMD("YZEPrivateChatNoticeGiftNotification")

#define qyParm_MCOBuyGuardSuccessNotification kHMD("YZEBuyGuardSuccessNotification")

#define qyParm_MCODiscoveryBaseDoughnutToTopNotification kHMD("YZEDiscoveryBaseDoughnutToTopNotification")

#define qyParm_MCOPublicHotChatNotification kHMD("YZEPublicHotChatNotification")

#define qyParm_MCOPublicHotChatHeadlineNotification kHMD("YZEPublicHotChatHeadlineNotification")



#define qyParm_MCOPublicHotGiftHeadlineNotification kHMD("YZEPublicHotGiftHeadlineNotification")


#define qyParm_MCORedPacketStartNotification kHMD("YZERedPacketStartNotification")


#define qyParm_MCORedPacketEndNotification kHMD("YZERedPacketEndNotification")

#define qyParm_MCORedPacketWillStartNotification kHMD("YZERedPacketWillStartNotification")


#define qyParm_MCONavigationPushNotification kHMD("YZENavigationPushNotification")

#define qyParm_MCONavigationPopNotification kHMD("YZENavigationPopNotification")

#define qyParm_MCOIMNetStatusChangeNotification kHMD("YZEIMNetStatusChangeNotification")


#define qyParm_MCOIMJWNotification kHMD("YZEIMJWNotification")


#define qyParm_MCOPrivateChatPlayDetailNotification kHMD("YZEPrivateChatPlayDetailNotification")

#define qyParm_MCOPrivateChatPlayBalanceNotification kHMD("YZEPrivateChatPlayBalanceNotification")


#define qyParm_MCOPrivateChatOrderRefreshNotification kHMD("YZEPrivateChatOrderRefreshNotification")



#define qyParm_XZKnighthoodNotification kHMD("XZKnighthoodNotification")



#define qyParm_MCOOrderDemandMsgNotification kHMD("YZEOrderDemandMsgNotification")

#define qyParm_MCORoomOrderDemandMsgNotification kHMD("YZERoomOrderDemandMsgNotification")



#define qyParm_MCORoomRedBagComingMsgNotification kHMD("YZERoomRedBagComingMsgNotification")

#define qyParm_MCORoomRedBagChangeMsgNotification kHMD("YZERoomRedBagChangeMsgNotification")


#define qyParm_MCORoomOpenTreasureMsgNotification kHMD("YZERoomOpenTreasureMsgNotification")


#define qyParm_MCOGetUserTitleMsgNotification kHMD("YZEGetUserTitleMsgNotification")



#define qyParm_XZRoomHotChangeNotification kHMD("XZRoomHotChangeNotification")


#define qyParm_XZRoomHotSettlementeNotification kHMD("XZRoomHotSettlementeNotification")


#define qyParm_XZMusicReadyType kHMD("music_team_ready")


#define qyParm_XZMusicLoginOut kHMD("music_team_exit")


#define qyParm_XZMusicGoTeam kHMD("music_team_enter")


#define qyParm_XZMusicRemoveUser kHMD("music_team_remove_user")


#define qyParm_XZMusicGame_immediate kHMD("music_game_immediate_enter")


#define qyParm_XZMusicInRoomWait kHMD("music_team_enter_user")


#define qyParm_XZMusicListRoomRemove kHMD("music_team_list_delete")



#define qyParm_MCOMusicRoomPublicMessageNotification kHMD("YZEMusicRoomPublicMessageNotification")


#define qyParm_MCOMatchSuccesNotification kHMD("YZEMatchSuccesNotification")


#define qyParm_MCOMatchfailureNotification kHMD("YZEMatchfailureNotification")


#define qyParm_XZGoGameROOMNotification kHMD("music_game_room_enter")

#define qyParm_XZGoOUTGameROOMNotification kHMD("XZGoOUTGameROOMNotification")

#define qyParm_XZGameGrabROOMNotification kHMD("music_game_grab_mike")

#define qyParm_XZCompletely_annihilat kHMD("completely_annihilat")

#define qyParm_XZJiechang_failure kHMD("XZJiechang_failure")

#define qyParm_XZJiechang_success kHMD("XZJiechang_success")

#define qyParm_XZAI_success kHMD("XZAI_success")

#define qyParm_XZGAMEEND kHMD("XZGAMEEND")

#define qyParm_XZMatchProgress kHMD("music_game_match_user_list")



#define qyParm_MCOLiveRoomEndLive kHMD("YZELiveRoomEndLive")

#define qyParm_MCOLiveRoomStartLive kHMD("YZELiveRoomStartLive")

#define qyParm_MCOLiveHostLeaveNotif kHMD("YZELiveHostLeaveNotif")

#define qyParm_MCOLiveHostEnterNotif kHMD("YZELiveHostEnterNotif")

#define qyParm_MCOLiveUpdateRoomBackgroundNotif kHMD("YZELiveUpdateRoomBackgroundNotif")


#define qyParm_MCOLiveRoomSelectTopic kHMD("YZELiveRoomSelectTopic")

#define qyParm_MCOLiveRoomNextTopic kHMD("YZELiveRoomNextTopic")

#define qyParm_MCOLiveRoomChangeTopic kHMD("YZELiveRoomChangeTopic")


#define qyParm_MCOLiveRoomRejectUpperSeat kHMD("YZELiveRoomRejectUpperSeat")


#define qyParm_MCORoomShareToAppRouter kHMD("yze_/voiceRoom/shareToApp")


#define qyParm_MCORoomPushToReportRouter kHMD("yze_/voiceRoom/pushToReport")


#define qyParm_MCORoomShrinkRouter kHMD("yze_/voiceRoom/shrink")


#define qyParm_MCORoomPushToResetRouter kHMD("yze_/voiceRoom/pushToReset")


#define qyParm_MCOQuitRoomRouter kHMD("yze_/voiceRoom/quit")


#define qyParm_MCORoomShowSetWelcomeRouter kHMD("yze_/voiceRoom/showSetWelcome")


#define qyParm_MCORoomTouchChatRouter kHMD("yze_/voiceRoom/touchChat")


#define qyParm_MCORoomTouchPrivateChatListRouter kHMD("yze_/voiceRoom/touchPrivateChatList")



#define qyParm_MCORoomTouchGiftRouter kHMD("yze_/voiceRoom/touchGift")


#define qyParm_MCORoomTouchHomePageRouter kHMD("yze_/voiceRoom/touchHomePage")


#define qyParm_MCORoomTouchPrivateChatRouter kHMD("yze_/voiceRoom/touchPrivateChat")


#define qyParm_MCORoomTouchPrivateChatRouterTeame kHMD("yze_/voiceRoom/touchPrivateChat/team")


#define qyParm_MCORoomTouchPrivateChatRouterGame kHMD("yze_/voiceRoom/touchPrivateChat/Game")


#define qyParm_MCORoomViewCardRouter kHMD("yze_/voiceRoom/viewCard")



#define qyParm_MCORoomTouchPlaceOrderRouter kHMD("yze_/voiceRoom/touchPlaceOrder")




#define qyParm_MCORoomViewTouchRedBagRouter kHMD("yze_/voiceRoom/touchRedBag")


#define qyParm_MCORoomPushHandRedBagRouter kHMD("yze_/voiceRoom/handRedBag")



#define qyParm_MCORoomCardTouchAtRouter kHMD("yze_/roomCard/rouchAt")


#define qyParm_MCOCardRadioHostInviteUserRouter kHMD("yze_/voiceRoom/cardRadioHostInviteUser")


#define qyParm_MCORoomUpdateGiftListRouter kHMD("yze_/voiceRoom/updateGiftList")


#define qyParm_MCORoomInviteListRouter kHMD("yze_/voiceRoom/inviteList")


#define qyParm_MCORoomCloseBySelfRouter kHMD("yze_/voiceRoom/closeBySelf")


#define qyParm_MCORoomViewRoomInfoRouter kHMD("yze_/voiceRoom/viewRoomInfo")


#define qyParm_MCORoomInfoAddAdminRouter kHMD("yze_/voiceRoom/addAdmin")


#define qyParm_MCORoomInfoAddBlackRouter kHMD("yze_/voiceRoom/addBlack")


#define qyParm_MCORoomInfoViewUserRouter kHMD("yze_/voiceRoomInfo/viewUser")


#define qyParm_MCORoomHoneyViewUserRouter kHMD("yze_/voiceRoomHoney/viewUser")


#define qyParm_MCORoomViewContributionRankRouter kHMD("yze_/voiceRoom/viewContributionRank")


#define qyParm_MCORoomViewGuardRankRouter kHMD("yze_/voiceRoom/viewGuardRank")

#define qyParm_MCOUserBindPhoneSuccessRouter kHMD("yze_/user/bindPhoneSuccess")


#define qyParm_MCORemoveAllDialogRouter kHMD("yze_/user/removeAllDialog")


#define qyParm_MCONeedCloseEffectsRouter kHMD("yze_/effects/needCloseEffects")



#define qyParm_MCORoomChangeDecorationRouter kHMD("yze_/fivePopre_decoration/changeDecoration")


#define qyParm_MCORoomSeatHoneyRouter kHMD("yze_/honey/seatHoney")


#define qyParm_MCOCancelCollectionRoomRouter kHMD("yze_/room/cancelCollection")


#define qyParm_MCOIgnoreAllDialogRouter kHMD("yze_/dialog/ignoreAll")


#define qyParm_MCODeleteDialogRouter kHMD("yze_/dialog/delete")



#define qyParm_MCOVoiceRoomDialogReadedRouter kHMD("yze_/dialog/voiceRoomReaded")


#define qyParm_MCOMessageDialogReadedRouter kHMD("yze_/dialog/messageReaded")


#define qyParm_MCORoomCheckRoomGiftRouter kHMD("yze_/gift/checkGiftRoom")

#define qyParm_MCORoomPaiPaiRuleRouter kHMD("yze_/gift/paipaiRule")

#define qyParm_MCORoomClickGameBtnRouter kHMD("yze_/voiceRoomGame/ClickGameBtn")


#define qyParm_MCORoomClickGameAddBtnRouter kHMD("yze_/voiceRoomGame/touchAdd")


#define qyParm_MCOBuyAvatarDecorationSuccessRouter kHMD("yze_/fivePopre_decoration/buyAvatarDecorationSuccess")


#define qyParm_MCOBuyDecorationSuccessRouter kHMD("yze_/fivePopre_decoration/buyDecorationSuccessRouter")


#define qyParm_MCODiscoveryPartyMoreRouter kHMD("yze_/discovery/partyMore")


#define qyParm_MCODiscoveryDoughnutMoreRouter kHMD("yze_/discovery/doughnutMore")




#define qyParm_MCOHotChatSelectHeadlineRouter kHMD("yze_/hotChat/selectHeadline")


#define qyParm_MCOUserPersonalDataCardPushToReportRouter kHMD("yze_/userPersonalDataCard/pushToReport")


#define qyParm_MCOUserPersonalDataCardTouchPrivateChatRouter kHMD("yze_/userPersonalDataCard/touchPrivateChat")




#define qyParm_MCOUserPersonalDataCardTouchGiftRouter kHMD("yze_/userPersonalDataCard/touchGift")


#define qyParm_MCOUserPersonalDataCardTouchAtRouter kHMD("yze_/userPersonalDataCard/TouchAt")



#define qyParm_MCOUserPersonalDataCardTouchAtRouterTeam kHMD("yze_/userPersonalDataCard/TouchAt/Team")



#define qyParm_MCOUserPersonalDataCardTouchAtRouterGame kHMD("yze_/userPersonalDataCard/TouchAt/Game")




#define qyParm_MCORedPacketRewardCheckDetailRouter kHMD("yze_/fivePopre_redPacket/rewardCheckDetail")




#define qyParm_MCOPrivateChatPushVCNotification kHMD("yze_/privateChat/hideOrder")



#define qyParm_XZDemandPopExpression kHMD("yze_/user/expression")




#define qyParm_XZUpWheat kHMD("yze_/user/UpWheat")



#define qyParm_XZTipGift kHMD("yze_/user/TipGift")



#define qyParm_WQWPKViewChangeHeight kHMD("yze_/pkView/ChangeHeight")




#define qyParm_MCOTabbarPushRecommndRoom kHMD("yze_/tabbar/pushRecommndRoom")





#define qyParm_MCOLiveRoomRefreshHeadRankRouter kHMD("YZELiveRoomRefreshHeadRankRouter")


#define qyParm_MCORoomLiveEnd kHMD("yze_/voiceRoom/liveEnd")


#define qyParm_MCORoomLiveClickRankRouter kHMD("yze_/voiceRoom/liveRank")



#define qyParm_MCORoomLiveFollowNotification kHMD("YZERoomLiveFollowNotification")


#define qyParm_MCORoomNamingNotification kHMD("YZERoomNamingNotification")


#define qyParm_MCOMUSICRoomTouchChatRouter kHMD("yze_/musicRoom/touchChat")


#define qyParm_MCOMUSICRoomTouchPrivateChatListRouter kHMD("yze_/musicRoom/touchPrivateChatList")



#define qyParm_MCOGOTOMusicRoom kHMD("yze_/gotoMusicRoom/true")


#define qyParm_XZVideoTurnAnswering kHMD("xz_/video/TurnAnswering")


#define qyParm_XZVideoAnswering kHMD("xz_/vicoe/VicoeAnswering")


#define qyParm_XZVideoHangup kHMD("xz_/vicoe/VoiceHangup")


#define qyParm_XZ_USER_VIDEO_MATCHING kHMD("XZ_USER_VIDEO_MATCHING")

#define qyParm_XZ_CALLANSWER kHMD("XZ_CALLANSWER")

#define qyParm_XZ_START_TIMING kHMD("start_timing")


#define qyParm_XZ_MATCHING_ANSWER kHMD("matching_answer")

#define qyParm_XZ_CALL_KILL kHMD("call_kill")

#define qyParm_XZ_MATCHING_DECLINE kHMD("matching_decline")


#define qyParm_W_SAYHILISTUrl kHMD("technician/user/sayHiList")

#define qyParm_W_SAYHIOPUrl kHMD("technician/user/sayHiOperate")


#define qyParm_XZNew_MangeList kHMD("technician/user/getAccompanyTypeConfig")


#define qyParm_XZNew_ChangeURL kHMD("technician/user/changeAccompanyType")



#define qyParm_XZNew_TKURL kHMD("technician/order/configReason")



#define qyParm_W_VISITSTAT kHMD("user/user/userVisitStat")

#define qyParm_W_TECHNICIANUSERLIST kHMD("technician/user/users")

#define qyParm_W_TECHNICIANCONSUMERTOP kHMD("technician/user/consumerTop")

#define qyParm_W_TECHNICIANSAYHi kHMD("technician/user/sayHi")



#define qyParm_W_LiveRoomStat kHMD("room/live/roomStat")


#define qyParm_LiveRoomClickFansRouter kHMD("live_room_click_right_fansteam")

#define qyParm_W_join_fans_not kHMD("join_fans_group_notify")
#define qyParm_W_fans_group_upgrade_notify kHMD("fans_group_upgrade_notify")

#define PSW_AES_KEY kHMD("jLPxjtrryxNMF3fP")
#define AES_IV_PARAMETER kHMD("aI0noh23QBCVYk0T")

#define qyParm_MCOSVGABS kstrForMat([[NSUserDefaults standardUserDefaults] valueForKey:@"YZEFilesApiUrl"], kHMD("static/ios/"))

#define qyParm_MCOSVGA1 kstrForMat(qyParm_MCOSVGABS, kHMD("chat_match.svga"))

#define qyParm_MCOSVGA9 kstrForMat(qyParm_MCOSVGABS, kHMD("singin_treasure_box.svga"))

#define qyParm_MCOSVGA10 kstrForMat(qyParm_MCOSVGABS, kHMD("go_room_default.svga"))


#define qyParm_MCOSVGA11 kstrForMat(qyParm_MCOSVGABS, kHMD("dating_suc_anmi.svga"))

#define qyParm_MCOSVGA15 kstrForMat(qyParm_MCOSVGABS, kHMD("PKCenterPro.svga"))

#define qyParm_MCOSVGA16 kstrForMat(qyParm_MCOSVGABS, kHMD("home_icon.svga"))

#define qyParm_MCOSVGA17 kstrForMat(qyParm_MCOSVGABS, kHMD("room_yellow.svga"))

#define qyParm_MCOSVGA18 kstrForMat(qyParm_MCOSVGABS, kHMD("red_packet_animation.svga"))



#define qyParm_MCORoomNewUserGiftCardRouter kHMD("first_enter_room_notify")


#define BUSINESS_ID kHMD("44e93b16843f4e9594e25a04b9a89eca")

#define KiWiKey "CPTEk3FveKtjjHOk7i5rA0qYmkZyU90emgaSK8gzZAE9Mcggj7zvW2JG6p4NwqSFinbxuOL3FbC934fe5O+yoY31xbwbZsvprfQ64YrFYTHqsBDt+M5RBpudAJlYAG7wGYuliuIwfh88iYWwAHs77rs8CyH9+4jEIpNARReaFRNyiCvhnTPnOYGcc7C4gti8jabTYFDlDCdD2Ow17+qzOUebXB/hw7X3sJCVIf6UhOOB9W6hFiOBKe1K7WuyRvStNkqoigfMX5lNAG6JARcLA83876AW+AkgBhI9OMFiiaOtAk0NY0PFJmY2lBlw4taFLh60JeFBoydyT7S6bPaOh6g3aDmKHfzdhY9tIsjJrvFfp03IDcPhaqFeByEzZslS8jmrRrn6wKcNzICSzQu10CdoeccmHpMGXNdBoB8mIlIBsCnskZbJFG0yhvm9kv0dv7QFeSmXSX37uzJSmC/X4zEADx2mCXB1UNhBmFjNxelbjJ6xXnLlYgxIt+GeTFK2tjh6zFuJV2zh1DlNqGHwRj4eEzM6DfPCx3w6FhojZmURZUK/zFu/PwQxq60tQkQHOP91h9SAZrNX89MCtiLpw7Oly4u0jmcZrdpQj1RPM2/zEThEeQDo8BooFDyzjJQTiaC3JDJ+XVisjcq/7LdovBgyz4aH7zTanQFSZfIKLCbAXj/Gos+5rNPeiiacYKqhgHgRpnKiWObFORYYSE2miA=="






#endif
