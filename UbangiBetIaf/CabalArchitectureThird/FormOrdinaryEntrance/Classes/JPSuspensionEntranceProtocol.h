
@protocol JPSuspensionEntranceProtocol <NSObject>

@required



- (BOOL)jp_isHideNavigationBar;

@optional




- (NSString *)jp_suspensionCacheMsg;




- (UIImage *)jp_suspensionLogoImage;



- (NSString *)jp_suspensionTitle;




- (void)jp_requestSuspensionLogoImageWithLogoView:(UIImageView *)qyParm_logoView;

- (void)jp_remoteVoiceSwitchWithVoiceButton:(UIButton *)qyParm_voiceButton;

- (void)jp_remoteVoiceSwitchOperationWithVoiceButton:(UIButton *)qyParm_voiceButton;

- (void)jp_clickToClose;


@end
