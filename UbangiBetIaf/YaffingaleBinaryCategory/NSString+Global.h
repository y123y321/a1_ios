


#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSString (Global)


- (NSString *)qyFunc_returnMaxLengthStr:(NSInteger)length;



- (NSString *)qyFunc_encodeToPercentEscapeString;



- (NSString *)qyFunc_decodeFromPercentEscapeString;


- (CGSize)qyFunc_sizeWithFont:(UIFont *)font maxH:(CGFloat)maxH;
- (CGSize)qyFunc_sizeWithFont:(UIFont *)font maxW:(CGFloat)maxW;
- (CGSize)qyFunc_sizeWithFont:(UIFont *)font;
+ (NSString *)qyFunc_returnCurrentDate;
+ (NSString *)qyFunc_returnCurrentDateHHMM;
+ (NSString *)qyFunc_returnCurrentDateByFormat:(NSString *)format;

+ (NSString *)qyFunc_getCurrentTimeStamp;
- (NSString *)qyFunc_returnDateFromTimeStamp;
- (NSString *)qyFunc_returnDateFromTimeStamp2;
- (NSString *)qyFunc_returnDateFromTimeStampByNaming;
- (NSString *)qyFunc_returnYueRiDateFromTimeStamp;

- (NSString *)qyFunc_returnThisYearDateFromTimeStamp;
- (NSString *)qyFunc_returnThisYearDateFromTimeStamp2;

- (NSString *)qyFunc_returnTodayDateFromTimeStamp;
- (NSString *)qyFunc_returnChatDateFromTimeStamp;
- (NSString *)qyFunc_returnChatDateFromTimeStamp2;
- (NSString *)qyFunc_returnDynamicDateFromTimeStamp;

- (NSString *)qyFunc_returnDateFromTimeStampByDateFormat:(NSString *)format;


- (BOOL)qyFunc_stringisBlankString;

- (BOOL)qyFunc_inputStringIsPureDigital;

- (NSString *)qyFunc_returnTypeWithCategoryType;
- (UIColor *)qyFunc_returnColorWithCategoryType;

- (NSArray<UIColor *>*)qyFunc_returnColorArrayWithCategoryType;


- (UIColor *)qyFunc_returnAlphaColorWithCategoryType:(CGFloat)alpha;

- (NSString *)returnPkTitleImg ;

- (UIColor *)qyFunc_returnSexAndAgeViewColorWithUserGender;
- (UIColor *)qyFunc_returnSexAndAgeViewAlphaColorWithUserGender:(CGFloat)alpha;

- (NSString *)qyFunc_returnSexImageNamedWithUserGender;

- (NSString *)qyFunc_returnSexWithUserGender;
- (NSString *)qyFunc_returnAgeWithUserBirth;
- (NSString *)qyFunc_returnRichLevelImageName;
- (NSString *)qyFunc_returnCharmLevelImageName;

- (NSString *)qyFunc_returnSkillLevelImageName;
- (NSString *)qyFunc_returnSkillLevelImageName2:(NSString *)gender ;

- (NSString *)qyFunc_returnUserOnlineStaus;
- (UIColor *)qyFunc_returnUserOnlineBigCircleColor;
- (UIColor *)qyFunc_returnUserOnlineSmallCircleColor;
- (NSString *)qyFunc_replaceWithString:(NSString *)string range:(NSRange)range;
- (NSString *)qyFunc_replaceWithString:(NSString *)string fromIndex:(NSInteger)fromIndex;
- (NSString *)qyFunc_replaceWithString:(NSString *)string fromIndex:(NSInteger)fromIndex toIndex:(NSInteger)toIndex;
- (NSString *)qyFunc_replaceWithAsteriskFromIndex:(NSInteger)fromIndex;
- (NSString *)qyFunc_replaceWithAsteriskFromIndex:(NSInteger)fromIndex toIndex:(NSInteger)toIndex;
- (BOOL)qyFunc_isSpecialNumber;
- (UIImage *)qyFunc_returnAvatarDecoration;
- (NSString *)qyFunc_returnUserRole;
- (NSString *)qyFunc_returnUserRoleIcon;
- (UIColor *)qyFunc_returnUserRoleBackgroundColor;
- (NSAttributedString *)qyFunc_yylabelEmotionStringWithEmojiHeight:(CGFloat)WH font:(UIFont *)font scale:(CGFloat)scale;
- (NSAttributedString *)qyFunc_yylabelEmotionStringWithEmojiHeight:(CGFloat)WH font:(UIFont *)font;

- (NSAttributedString *)qyFunc_yylabelEmotionStringWithEmojiHeight:(CGFloat)WH font:(UIFont *)font scalePercent:(CGFloat)scalePercent;
- (NSString *)qyFunc_returnWebUrl;
- (NSString *)qyFunc_returnWebUrlForKiwi;

+ (NSString *)deleteSpecailString:(NSString *)string;
+ (NSString *)deleteStringForNum:(NSString *)string;
+ (NSString *)getCurrentStringForString:(NSString *)baseString numString:(NSString *)numString;

+ (void)signTimeForTask:(NSHTTPURLResponse *)response;


+ (NSString *)qyFunc_getDocumentPath;
+ (NSString *)qyFunc_getUploadMusicDocumentPath;

- (NSString *)qyFunc_returnContentWithPrivateChatTypeContent:(NSString *)content from_id:(NSString *)from_id;

- (UIImage *)qyFunc_defaultCapInsetsResizableImage;
- (UIImage *)qyFunc_resizableImageWithCapInsets:(UIEdgeInsets)capInsets;

- (NSArray <NSTextCheckingResult *>*)qyFunc_topicRegularExpression;

- (NSArray <NSTextCheckingResult *>*)qyFunc_emojiRegularExpression;
- (NSString *)qyFunc_returnZodicWithBirthDay;
- (NSString *)qyFunc_returnMDHMSFromTimeStamp;

+ (NSString *)qyFunc_weekdayStringWithDate:(NSString *)datestr;
- (NSString *)qyFunc_returnDateFromTimeStampNYR;

+ (NSString *)qyFunc_returnWeekdayStringWithDate:(NSString *)timeStamp;

- (NSString *)GetTomorrowDay:(NSString *)aDate;
+(NSInteger)qyFunc_timeSwitchTimestamp:(NSString *)formatTime andFormatter:(NSString *)format;
+ (NSAttributedString *)qyFunc_returnTechnicianPriceAttr:(NSString *)qyParm_technician_coin :(NSString*)qyParm_skill_single_unit;
+ (NSAttributedString *)qyFunc_returnTechnicianPriceAttr:(NSString *)qyParm_technician_coin coinFont:(float)coinFont :(NSString*)qyParm_skill_single_unit unitFont:(float)unitFont;

- (NSString *)qyFunc_getPriceTwoFloat;

- (UIColor *)XZ_returnSexAndAgeViewColorWithUserGender;

- (NSString *)qyFunc_updateTimeForRow:(NSString *)createTimeString;


+ (NSString *)backRoomId:(NSString *)roomid userId:(NSString *)userId;

- (NSString *)backHeartValue ;

- (NSString *)zz_addSpace;


+ (UIImage *)qyFunc_backMenxinImg :(NSString *)userAgent;

- (NSString *)qyFunc_AppendGif;



- (BOOL)qyFunc_checkPassword;

@end

NS_ASSUME_NONNULL_END
