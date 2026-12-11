
#import "NSString+Global.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_FaceView.h"
#import "NSDate+Extension.h"
@implementation NSString (Global)


- (NSString *)qyFunc_returnMaxLengthStr:(NSInteger)length{
    if (self.length > length) {
        return [NSString stringWithFormat:@"%@...",[self substringWithRange:NSMakeRange(0, length)]];
    }
    return self;
}



- (NSString *)qyFunc_encodeToPercentEscapeString {
   NSString *encode = [self stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
    return encode;
}



- (NSString *)qyFunc_decodeFromPercentEscapeString {
    
    NSString*decodeString = [self stringByRemovingPercentEncoding];
    return decodeString;
}

+ (NSString *)qyFunc_getCurrentTimeStamp {
    
    NSDate *datenow = [NSDate date];
    
    NSString *timeSp = [NSString stringWithFormat:kHMD("%ld"), (long)[datenow timeIntervalSince1970]];
    return timeSp;
}

- (NSString *)qyFunc_returnDateFromTimeStamp {
    if (self.intValue <= 0) {
        return @"";
    }
    return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd HH:mm:ss"];
}

- (NSString *)qyFunc_returnDateFromTimeStampByNaming {
    return [self qyFunc_returnDateFromTimeStampByDateFormat:kHMD("MM-dd HH:mm")];
}

- (NSString *)qyFunc_returnDateFromTimeStamp2 {
    return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd"];
}



- (NSString *)qyFunc_returnMDHMSFromTimeStamp {
    return [self qyFunc_returnDateFromTimeStampByDateFormat:@"MM-dd HH:mm:ss"];
}

- (NSString *)qyFunc_returnDateFromTimeStampNYR {
    return [self qyFunc_returnDateFromTimeStampByDateFormat:kHMD("yyyy-MM-dd HH:mm")];


}


+ (NSString *)qyFunc_returnCurrentDate {
    return [NSString qyFunc_returnCurrentDateByFormat:@"yyyy-MM-dd"];
}

+ (NSString *)qyFunc_returnCurrentDateHHMM {
    return [NSString qyFunc_returnCurrentDateByFormat:@"HH:mm"];
}

+ (NSString *)qyFunc_returnCurrentDateByFormat:(NSString *)format{
    static NSDateFormatter *_formatter;
    
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _formatter = [[NSDateFormatter alloc] init];
        [_formatter setDateStyle:NSDateFormatterMediumStyle];
        [_formatter setTimeStyle:NSDateFormatterShortStyle];
        NSTimeZone* timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];
        [_formatter setTimeZone:timeZone];
    });
    
    [_formatter setDateFormat:format];
    
    NSDate *date= [NSDate date];
    
    return [_formatter stringFromDate:date];
}



- (NSString *)qyFunc_returnYueRiDateFromTimeStamp {
    return [self qyFunc_returnDateFromTimeStampByDateFormat:@"MM月dd日"];
}



- (NSString *)qyFunc_returnThisYearDateFromTimeStamp {
   NSDate *date= [NSDate dateWithTimeIntervalSince1970:[self integerValue]];
    
    if ([date qyFunc_isThisYear]) {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"MM-dd HH:mm:ss"];
    } else {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    }
}
- (NSString *)qyFunc_returnThisYearDateFromTimeStamp2 {
    if ([self integerValue]<=0) {
        return @"";

    }
   NSDate *date= [NSDate dateWithTimeIntervalSince1970:[self integerValue]];
    return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd HH:mm"];

    if ([date qyFunc_isThisYear]) {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:kHMD("MM-dd HH:mm")];
    } else {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd HH:mm"];
    }
}

- (NSString *)qyFunc_returnTodayDateFromTimeStamp {
    
    NSDate *createDate = [NSDate dateWithTimeIntervalSince1970:[self integerValue]];
    if ([createDate qyFunc_isToday]) {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"今天 HH:mm:ss"];
    } else {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    }
    
}

- (NSString *)qyFunc_returnDateFromTimeStampByDateFormat:(NSString *)format{
    
    static NSDateFormatter *_formatter;
    
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _formatter = [[NSDateFormatter alloc] init];
        [_formatter setDateStyle:NSDateFormatterMediumStyle];
        [_formatter setTimeStyle:NSDateFormatterShortStyle];
        NSTimeZone* timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];

        [_formatter setTimeZone:timeZone];
    });
    [_formatter setDateFormat:format];
   NSDate *date= [NSDate dateWithTimeIntervalSince1970:[self integerValue]];
    
    return [_formatter stringFromDate:date];
}


- (NSString *)qyFunc_returnChatDateFromTimeStamp {
    
    
    NSDate *createDate = [NSDate dateWithTimeIntervalSince1970:[self integerValue]];
    
    
    NSDate *now = [NSDate date];
    
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSCalendarUnit unit = NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay | NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond;
    NSDateComponents *cmps = [calendar components:unit fromDate:createDate toDate:now options:0];
    
    if ([createDate qyFunc_isThisYear]) { 
        if ([createDate qyFunc_isYesterday]) {
            return [self qyFunc_returnDateFromTimeStampByDateFormat:[NSString stringWithFormat:@"%@ HH:mm", @"昨天"]];
        } else if ([createDate qyFunc_isToday]) {
            if (cmps.hour >= 1) {
                return [NSString stringWithFormat:@"%d%@", (int)cmps.hour, @"小时前"];
            } else if (cmps.minute >= 1) {
                return [NSString stringWithFormat:@"%d%@", (int)cmps.minute, @"分钟前"];
            } else {
                return @"刚刚";
            }
        } else {
            return [self qyFunc_returnDateFromTimeStampByDateFormat:kHMD("MM-dd HH:mm")];


        }
    } else {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd HH:mm"];
    }
}

- (NSString *)qyFunc_returnChatDateFromTimeStamp2 {
    NSDate *createDate = [NSDate dateWithTimeIntervalSince1970:[self integerValue]];
    NSDate *now = [NSDate date];
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSCalendarUnit unit = NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay | NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond;
    NSDateComponents *cmps = [calendar components:unit fromDate:createDate toDate:now options:0];
    
    if ([createDate qyFunc_isThisYear]) {
        if ([createDate qyFunc_isYesterday]) {
            return [self qyFunc_returnDateFromTimeStampByDateFormat:[NSString stringWithFormat:@"%@ HH:mm", @"昨天"]];
        } else if ([createDate qyFunc_isToday]) {
            if (cmps.hour >= 1) {
                return [NSString stringWithFormat:@"%d%@", (int)cmps.hour, @"小时前"];
            } else if (cmps.minute >= 1) {
                return [NSString stringWithFormat:@"%d%@", (int)cmps.minute, @"分钟前"];
            } else {
                return @"刚刚";
            }
        } else {
            return [self qyFunc_returnDateFromTimeStampByDateFormat:kHMD("MM-dd")];

        }
    } else {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd"];
    }
}

- (NSString *)qyFunc_returnDynamicDateFromTimeStamp {
    NSDate *createDate = [NSDate dateWithTimeIntervalSince1970:[self integerValue]];
    NSDate *now = [NSDate date];
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSCalendarUnit unit = NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay | NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond;
    NSDateComponents *cmps = [calendar components:unit fromDate:createDate toDate:now options:0];
    
    if ([createDate qyFunc_isThisYear]) {
        if (cmps.year == 0 && cmps.month == 0) {
            if (cmps.day == 0) {
                if (cmps.hour >= 1 && cmps.hour <= 24) {
                   return [NSString stringWithFormat:@"%d%@", (int)cmps.hour, @"小时前"];
                } else if (cmps.minute >= 1) {
                   return [NSString stringWithFormat:@"%d%@", (int)cmps.minute, @"分钟前"];
                } else{
                   return @"刚刚";
                }
            }else if (cmps.day < 7) {
                return [NSString stringWithFormat:@"%d%@", (int)cmps.day, @"天前"];
            }
        }
        return [self qyFunc_returnDateFromTimeStampByDateFormat:kHMD("MM-dd")];
    } else {
        return [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd"];
    }
}

- (CGSize)qyFunc_sizeWithFont:(UIFont *)font maxH:(CGFloat)maxH
{
    NSMutableDictionary *qyParm_attrs = [NSMutableDictionary dictionary];
    qyParm_attrs[NSFontAttributeName] = font;
    CGSize maxSize = CGSizeMake(MAXFLOAT, maxH);
    
    
    return [self boundingRectWithSize:maxSize options:NSStringDrawingUsesLineFragmentOrigin attributes:qyParm_attrs context:nil].size;
}

- (CGSize)qyFunc_sizeWithFont:(UIFont *)font maxW:(CGFloat)maxW
{
    
    NSMutableDictionary *qyParm_attrs = [NSMutableDictionary dictionary];
    qyParm_attrs[NSFontAttributeName] = font;
    CGSize maxSize = CGSizeMake(maxW, MAXFLOAT);
    
    
    return [self boundingRectWithSize:maxSize options:NSStringDrawingUsesLineFragmentOrigin attributes:qyParm_attrs context:nil].size;
}





- (CGSize)qyFunc_sizeWithFont:(UIFont *)font
{
    return [self qyFunc_sizeWithFont:font maxW:MAXFLOAT];
}

- (BOOL)qyFunc_stringisBlankString{
    
    if (![self isKindOfClass:[NSString class]]) {
        return YES;
    }
    
    if (self == nil || self == NULL) {
        return YES;
    }
    
    if (!self) {
        return YES;
    }

    if ([self isKindOfClass:[NSNull class]]) {
        return YES;
    }
    if (self.length <= 0) {
        return YES;
    }
    NSCharacterSet *set = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    NSString *trimmedStr = [self stringByTrimmingCharactersInSet:set];
    if (!trimmedStr.length) {
        return YES;
    }
    
    return NO;
}
- (BOOL)qyFunc_inputStringIsPureDigital {
    if (self.length == 0) {
        return NO;
    }
    NSString *regex = kHMD("[0-9]*");

    NSPredicate *pred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@",regex];
    if ([pred evaluateWithObject:self]) {
        return YES;
    }
    return NO;
}

- (NSString *)qyFunc_returnTypeWithCategoryType {
    
    NSArray <YZERoomCategoryTypeModel *>*array = [QYCLA_YZEGlobalTool qyFunc_getRoomCategoryTypeArray];

    NSString *returnString;
    for (YZERoomCategoryTypeModel *model in array) {
        
        if ([model.type isEqualToString:self]) {
            returnString = model.title;
            break;
        }
    }

    return returnString;
}
- (UIColor *)qyFunc_returnColorWithCategoryType {
    
    if ([self isEqualToString:qyParm_MCORoomTagNormal]) {
        return kGreenColor;
    } else if ([self isEqualToString:qyParm_MCORoomTagRadio]) {
        return  kColor(0xFFB75A);
    } else if ([self isEqualToString:qyParm_MCORoomTagMusic]) {
        return  kColor(0x6FDFFF);
    } else if ([self isEqualToString:qyParm_MCORoomTagFriend]) {
        return  kPinkColor;
    } else if ([self isEqualToString:qyParm_MCORoomTagBattle]) {
        return  kThemeColor;
    } else if ([self isEqualToString:qyParm_MCORoomTagOrder]) {
        return  kColor(0xFFB440);
    } else {
        return  kGreenColor;
    }
    
}

- (NSArray<UIColor *> *)qyFunc_returnColorArrayWithCategoryType{
    
    if ([self isEqualToString:qyParm_MCORoomTagNormal]) {
        return  @[kColor(0x9F7FFF),kColor(0xB53EFF)];
    } else if ([self isEqualToString:qyParm_MCORoomTagRadio]) {
        return  @[kColor(0x80D9FF),kColor(0x3EC6FF)];
    } else if ([self isEqualToString:qyParm_MCORoomTagMusic]) {
        return  @[kColor(0xFF7FC1),kColor(0xF43EFF)];
    } else if ([self isEqualToString:qyParm_MCORoomTagFriend]) {
        return  @[kColor(0xFF4D63),kColor(0xFF6E77)];
    } else if ([self isEqualToString:qyParm_MCORoomTagBattle]) {
        return  @[kColor(0x8B7FFF),kColor(0x493EFF)];
    } else if ([self isEqualToString:qyParm_MCORoomTagOrder]) {
        return  @[kColor(0xFF693F),kColor(0xFF996E)];
    } else if ([self isEqualToString:@"PK"]) {


        return  @[kColor(0xFF53CE),kColor(0x2D6FFF)];
    } else {
        return  @[kColor(0x9F7FFF),kColor(0xB53EFF)];
    }
    
}
- (UIColor *)qyFunc_returnAlphaColorWithCategoryType:(CGFloat)alpha {
    
    if ([self isEqualToString:qyParm_MCORoomTagNormal]) {
        return kRGBColor(0x29EB80, alpha);
    } else if ([self isEqualToString:qyParm_MCORoomTagRadio]) {
        return  kRGBColor(0xFFB75A, alpha);
    } else if ([self isEqualToString:qyParm_MCORoomTagMusic]) {
        return  kRGBColor(0x6FDFFF, alpha);
    } else if ([self isEqualToString:qyParm_MCORoomTagFriend]) {
        return  kRGBColor(0xFF71B4, alpha);
    } else if ([self isEqualToString:qyParm_MCORoomTagBattle]) {
        return  kThemeAlphaColor(alpha);
    } else {
        return  kRGBColor(0x29EB80, alpha);
    }
    
}

- (NSString *)returnPkTitleImg {
    if ([self isEqualToString:kHMD("first_sort")]) {

        return kstrForMat(kHMD("icon-party-top"), @"1");

    }else if ([self isEqualToString:kHMD("second_sort")]){

        return kstrForMat(kHMD("icon-party-top"), @"2");

    }else if ([self isEqualToString:kHMD("third_sort")]){

        return kstrForMat(kHMD("icon-party-top"), @"3");

    }else if ([self isEqualToString:kHMD("new_room")]){

        return kHMD("icon-party-new");

    }else if ([self isEqualToString:kHMD("first_place")]) {

        return kHMD("room_pk_title_one_icon");

    }else if ([self isEqualToString:kHMD("second_place")]) {

        return kHMD("room_pk_title_two_icon");

    }else if ([self isEqualToString:kHMD("third_place")]) {

        return kHMD("room_pk_title_three_icon");
        
    }
    else if ([self isEqualToString:@"activity_room_first"]){
        return @"activity_room_first";
    }else if ([self isEqualToString:@"activity_room_second"]){
        return @"activity_room_second";
    }else if ([self isEqualToString:@"activity_room_third"]){
        return @"activity_room_third";
    }
    else{
        return self;
    }
}


- (BOOL)qyFunc_isSpecialNumber {
    
    if (self.length < 8) {
        return YES;
    }
    return NO;
    
}

- (UIColor *)qyFunc_returnSexAndAgeViewColorWithUserGender {
    
    if ([self isEqualToString:kFemale]) {


        return kPinkColor;
    } else {
        return kColor(0x3EC6FF);
    }
}

- (UIColor *)XZ_returnSexAndAgeViewColorWithUserGender {
    
    if ([self isEqualToString:kFemale]) {


        return kColor(0x53B9FF);
    } else {
        return kColor(0xF33D60);
    }
}

- (UIColor *)qyFunc_returnSexAndAgeViewAlphaColorWithUserGender:(CGFloat)alpha {
    
    if ([self isEqualToString:kFemale]) {


        return kRGBColor(0xff5278, alpha);
    } else {
        return kRGBColor(0x52b8ff, alpha);
    }
}



- (NSString *)qyFunc_returnSexImageNamedWithUserGender {
    if ([self isEqualToString:kFemale]) {
        return kHMD("gender_female");
    } else {
        return kHMD("gender_male");
    }
}


- (NSString *)qyFunc_returnSexWithUserGender {

    if ([self isEqualToString:kFemale]) {
        return @"女";
    } else if ([self isEqualToString:kMale]) {
        return @"男";
    } else {
       return @"未知";
    }
}
- (NSString *)qyFunc_returnAgeWithUserBirth{
    
    if (!self.isNotBlank) {
        return @"22";

    }
    
    static NSDateFormatter *formatter;
    
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        formatter = [[NSDateFormatter alloc] init];
        
        [formatter setDateStyle:NSDateFormatterMediumStyle];
        
        [formatter setTimeStyle:NSDateFormatterShortStyle];
        
        [formatter setDateFormat:@"yyyy-MM-dd"];


        
        NSTimeZone *timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];


        
        [formatter setTimeZone:timeZone];
    });
    
    
    
    NSDate *confromTimesp = [formatter dateFromString:self];
    
    
    NSDateComponents *components1 = [[NSCalendar currentCalendar] components:NSDayCalendarUnit | NSMonthCalendarUnit | NSYearCalendarUnit fromDate:confromTimesp];
    NSInteger brithDateYear  = [components1 year];
    NSInteger brithDateDay   = [components1 day];
    NSInteger brithDateMonth = [components1 month];
    
    NSDateComponents *components2 = [[NSCalendar currentCalendar] components:NSDayCalendarUnit | NSMonthCalendarUnit | NSYearCalendarUnit fromDate:[NSDate date]];
    NSInteger currentDateYear  = [components2 year];
    NSInteger currentDateDay   = [components2 day];
    NSInteger currentDateMonth = [components2 month];
    
    NSInteger iAge = currentDateYear - brithDateYear - 1;
    if ((currentDateMonth > brithDateMonth) || (currentDateMonth == brithDateMonth && currentDateDay >= brithDateDay)) {
        iAge++;
    }
    

    
    return @(iAge).stringValue;
}

- (NSString *)qyFunc_returnRichLevelImageName {
    
    if ([self integerValue] <= 0) {
        return kHMD("molive_icon_wealth_lv_1");

    }
    
    return [NSString stringWithFormat:@"molive_icon_wealth_lv_%@", self];
    
}
- (NSString *)qyFunc_returnCharmLevelImageName {
    
    if ([self integerValue] <= 0) {
        return kHMD("molive_icon_charm_lv_1");

    }
    
    return [NSString stringWithFormat:@"molive_icon_charm_lv_%@", self];
}


- (NSString *)qyFunc_returnSkillLevelImageName2:(NSString *)gender {
    if ([self integerValue] <= 0) {
        return kHMD("skill_level_v1");

    }
    
    if ([self intValue] == 5) {
        return [gender isEqualToString:kMale] ? kHMD("v5_man") : kHMD("v5_woman");


    }
        
    return [NSString stringWithFormat:@"skill_level_v%@", self];
}


- (NSString *)qyFunc_returnSkillLevelImageName {
    return [self qyFunc_returnSkillLevelImageName2:[QYCLA_UserDefaults qyFunc_getUserModel].user_gender];
}



- (NSString *)qyFunc_returnUserOnlineStaus {
    if ([self isEqualToString:@"0"]) {



        return @"勿扰";
    }else if ([self isEqualToString:@"1"]){



        return @"离线";
    }else if ([self isEqualToString:@"2"]){



        return @"忙碌";
    } else if ([self isEqualToString:@"3"]){



        return @"在线";
    } else {
        return @"在线";
    }
}

- (UIColor *)qyFunc_returnUserOnlineBigCircleColor {
    if ([self isEqualToString:@"0"]) {



        return kThemeAlphaColor(0.4);
    }else if ([self isEqualToString:@"1"]){



 
        return kRGBColor(0xCCCCCC, 0.4);
    }else if ([self isEqualToString:@"2"]){



        return kThemeAlphaColor(0.4);
    } else if ([self isEqualToString:@"3"]){



        return kRGBColor(0x29EB80, 0.4);
    } else {
        return kRGBColor(0x29EB80, 0.4);
    }
}

- (UIColor *)qyFunc_returnUserOnlineSmallCircleColor {
    if ([self isEqualToString:@"0"]) {



         return kThemeColor;
    }else if ([self isEqualToString:@"1"]){



         return kColor(0xCCCCCC);
    }else if ([self isEqualToString:@"2"]){



         return kThemeColor;
    } else if ([self isEqualToString:@"3"]){



         return kGreenColor;
    } else {
         return kGreenColor;
    }
}

- (NSString *)qyFunc_replaceWithString:(NSString *)string range:(NSRange)range{

    if (range.location + range.length > self.length) {
        return self;
    }
    
    NSString *subString = [self substringWithRange:range];
    
    return [self stringByReplacingOccurrencesOfString:subString withString:string];
    
    
}

- (NSString *)qyFunc_replaceWithString:(NSString *)string fromIndex:(NSInteger)fromIndex {
    
    if (fromIndex >= self.length || fromIndex < 0) {
        return self;
    }
    
    NSString *newString = [self substringFromIndex:fromIndex];
    
    NSRange range = [self rangeOfString:newString];
    
    return [self qyFunc_replaceWithString:string range:range];
    
}

- (NSString *)qyFunc_replaceWithString:(NSString *)string fromIndex:(NSInteger)fromIndex toIndex:(NSInteger)toIndex {
    
    if ((fromIndex >= self.length || fromIndex < 0) || (toIndex >= self.length || toIndex < 0) || fromIndex >= (self.length - toIndex)) {
        return self;
    }
    
    NSString *newString1 = [self substringFromIndex:fromIndex];
    
    NSString *newString2 = [newString1 substringToIndex:newString1.length - toIndex];
    
    NSRange range = [self rangeOfString:newString2];
    
    return [self qyFunc_replaceWithString:string range:range];
    
}


- (NSString *)qyFunc_replaceWithAsteriskFromIndex:(NSInteger)fromIndex {
    
    if (fromIndex >= self.length || fromIndex < 0) {
        return self;
    }
    
    NSString *newString = [self substringFromIndex:fromIndex];
    
    NSRange range = [self rangeOfString:newString];
    
    NSMutableArray *temple = [NSMutableArray array];
    for (NSInteger i = 0; i < newString.length; i ++) {
        [temple addObject:@"*"];



    }
    
    NSString *asterisk = [temple componentsJoinedByString:@""];



    
    return [self qyFunc_replaceWithString:asterisk range:range];
    
}

- (NSString *)qyFunc_replaceWithAsteriskFromIndex:(NSInteger)fromIndex toIndex:(NSInteger)toIndex {
    
    if ((fromIndex >= self.length || fromIndex < 0) || (toIndex >= self.length || toIndex < 0) || fromIndex >= (self.length - toIndex)) {
        return self;
    }
    
    NSString *newString1 = [self substringFromIndex:fromIndex];
    
    NSString *newString2 = [newString1 substringToIndex:newString1.length - toIndex];
    
    NSRange range = [self rangeOfString:newString2];
    
    
    NSMutableArray *temple = [NSMutableArray array];
    for (NSInteger i = 0; i < newString2.length; i ++) {
        [temple addObject:@"*"];



    }
    
    NSString *asterisk = [temple componentsJoinedByString:@""];



    
    return [self qyFunc_replaceWithString:asterisk range:range];
    
}



- (UIImage *)qyFunc_returnAvatarDecoration {
    
    if ([self integerValue] <= 0) {
        return nil;
    }
    
    return [QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:@"avatar_decoration_%@", self]];
    
}

- (NSString *)qyFunc_returnUserRole {
    
    if ([self isEqualToString:kHMD("super_admin")]) {


        return @"官方";
    } else if ([self isEqualToString:kHMD("owner")]) {


        return @"房主";
    } else if ([self isEqualToString:kHMD("admin")]) {


        return @"管理";
    } else {
        return @"";



    }
}

- (NSString *)qyFunc_returnUserRoleIcon {
    
    if ([self isEqualToString:kHMD("super_admin")]) {


        return kHMD("icon_room_official");


    } else if ([self isEqualToString:kHMD("owner")]) {


        return kHMD("icon_room_owner");

    } else if ([self isEqualToString:kHMD("admin")]) {


        return kHMD("icon_room_admin");

    } else {
        return @"";



    }
}


- (UIColor *)qyFunc_returnUserRoleBackgroundColor {
    
    if ([self isEqualToString:kHMD("super_admin")]) {


        return kColor(0xFF6666);
    } else if ([self isEqualToString:kHMD("owner")]) {


        return kThemeColor;
    } else if ([self isEqualToString:kHMD("admin")]) {


        return kColor(0xFFA115);
    } else {
        return nil;
    }
}

- (NSArray <NSTextCheckingResult *>*)qyFunc_topicRegularExpression {
    
    static NSRegularExpression *regex;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        regex = [NSRegularExpression regularExpressionWithPattern:@"#[^#]+?#" options:kNilOptions error:NULL];

    });
   
    NSString *qyParm_str = self;
    NSArray *matches = [regex matchesInString:qyParm_str options:0 range:NSMakeRange(0, qyParm_str.length)];
    
    
    return matches;
    
   
}


- (NSArray <NSTextCheckingResult *>*)qyFunc_emojiRegularExpression {
    
    static NSRegularExpression *regex;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        regex = [NSRegularExpression regularExpressionWithPattern:
                 @"\\[[a-zA-Z0-9\\/\\u4e00-\\u9fa5]+\\]" options:kNilOptions error:NULL];

    });
   
    NSString *qyParm_str = self;
    NSArray *matches = [regex matchesInString:qyParm_str options:0 range:NSMakeRange(0, qyParm_str.length)];
    
    
    return matches;
    
   
}


- (NSAttributedString *)qyFunc_yylabelEmotionStringWithEmojiHeight:(CGFloat)WH font:(UIFont *)font scalePercent:(CGFloat)scalePercent {
    
    NSMutableAttributedString *attributeString = [[NSMutableAttributedString alloc] initWithString:self];
    
    if([[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups.count == 0){
        return attributeString;
    }
    

    
    NSError *error = nil;
    NSRegularExpression *re = [NSRegularExpression regularExpressionWithPattern:
                               @"\\[[a-zA-Z0-9\\/\\u4e00-\\u9fa5]+\\]" options:NSRegularExpressionCaseInsensitive error:&error];
    if (!re) {
        kLog(@"%@", [error localizedDescription]);
        return attributeString;
    }
    
    NSArray *qyParm_resultArray = [re matchesInString:self options:0 range:NSMakeRange(0, self.length)];
    
    YZEFaceGroup *group = [[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups[0];
    
    NSMutableArray *imageArray = [NSMutableArray arrayWithCapacity:qyParm_resultArray.count];
    for(NSTextCheckingResult *match in qyParm_resultArray) {
        NSRange range = [match range];
        NSString *subStr = [self substringWithRange:range];
        
        for (YZEFaceCellData *qyParm_face in group.qyParm_faces) {
            
            
            if ([qyParm_face.name isEqualToString:subStr]) {
                
                
                UIImageView *imageView = [[UIImageView alloc] initWithImage:[[[QYCLA_YZEUIKit sharedInstance] getConfig] getFaceFromCache:qyParm_face.path]];
                imageView.size = CGSizeMake(imageView.size.width * scalePercent, imageView.size.height *scalePercent);
                NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:imageView contentMode:UIViewContentModeCenter attachmentSize:imageView.size alignToFont:font alignment:YYTextVerticalAlignmentCenter];
                
                
                NSMutableDictionary *imageDic = [NSMutableDictionary dictionaryWithCapacity:2];
                [imageDic setObject:attachText forKey:kHMD("image")];

                [imageDic setObject:[NSValue valueWithRange:range] forKey:kHMD("range")];

                [imageArray addObject:imageDic];
                
            }
        }
    }
    
    for (int i = (int)imageArray.count -1; i >= 0; i--) {
        NSRange range;
        [imageArray[i][kHMD("range")] getValue:&range];

        [attributeString replaceCharactersInRange:range withAttributedString:imageArray[i][kHMD("image")]];

    }
    return attributeString;
    
}


- (NSAttributedString *)qyFunc_yylabelEmotionStringWithEmojiHeight:(CGFloat)WH font:(UIFont *)font scale:(CGFloat)scale {
    
    return [self qyFunc_yylabelEmotionStringWithEmojiHeight:WH font:font scalePercent:1];
    
}

- (NSAttributedString *)qyFunc_yylabelEmotionStringWithEmojiHeight:(CGFloat)WH font:(UIFont *)font
{
    
    return [self qyFunc_yylabelEmotionStringWithEmojiHeight:WH font:font scale:3];
}


- (NSString *)qyFunc_returnWebUrl {
    NSString *path = [self stringByReplacingOccurrencesOfString:kHMD(":app_flg") withString:qyParm_MCOPackageName];
    if ([path hasPrefix:@"agreement/"]) {
        NSURL *url = [NSURL URLWithString:path relativeToURL:[NSURL URLWithString:YZEApiUrl ?: @""]];
        return url.absoluteString ?: @"";
    }
    return [NSString stringWithFormat:@"%@%@", YZEWebApiUrl, path];
}

- (NSString *)qyFunc_returnWebUrlForKiwi {
    
    if ([self hasPrefix:@"http://"]|| [self hasPrefix:@"https://"]) {
        return self;
    }
    
    NSString *string = self;
    if ([self hasPrefix:@"show::"]) {
        string= [self stringByReplacingOccurrencesOfString:@"show::" withString:YZEShowUrl];
    }
    
    if ([self hasPrefix:@"static::"]) {
        string= [self stringByReplacingOccurrencesOfString:@"static::" withString:YZEStaticUrl];
    }

    string= [NSString stringWithFormat:@"%@%@",YZEWebApiUrl,string];
    return string;
}



//去掉/+=
+ (NSString *)deleteSpecailString:(NSString *)string{
    
    NSString * imageString = string;
    if ([imageString containsString:@"+"]) {
        imageString =  [imageString stringByReplacingOccurrencesOfString:@"+" withString:@""];
    }
    if ([imageString containsString:@"/"]) {
        imageString =  [imageString stringByReplacingOccurrencesOfString:@"/" withString:@""];
    }
    if ([imageString containsString:@"="]) {
        imageString =  [imageString stringByReplacingOccurrencesOfString:@"=" withString:@""];
    }
    return imageString;
}
//去掉剥离出数字
+ (NSString *)deleteStringForNum:(NSString *)string{
    NSCharacterSet *character = [[NSCharacterSet decimalDigitCharacterSet] invertedSet];
    NSString *str= [[string componentsSeparatedByCharactersInSet:character] componentsJoinedByString:@""];
    return str;
}

+ (void)signTimeForTask:(NSHTTPURLResponse *)response{
    NSDictionary *allHeaders = response.allHeaderFields;
    NSString *gmtString = allHeaders[@"Date"];
    // 格式化日期（示例代码）
    NSDateFormatter *dMatter = [[NSDateFormatter alloc] init];
    dMatter.timeZone = [NSTimeZone timeZoneWithName:@"GMT"];
    dMatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"en"];
    dMatter.dateFormat = @"EEE, dd MMM yyyy HH:mm:ss z";
    NSDate *gmtDate = [dMatter dateFromString:gmtString];

    NSTimeInterval timeStamp = [gmtDate timeIntervalSince1970];
    NSInteger time = [NSString qyFunc_getCurrentTimeStamp].integerValue;

    int sapce = 0;
    if (timeStamp > time) {
        if (timeStamp - time > 10) {
            sapce = timeStamp - time;
        }
    }else if (timeStamp < time){
        if (time - timeStamp > 10) {
            sapce = - (time - timeStamp);
        }
    }
//    NSLog(@"oldTime = %.0f, newTime= %ld ",timeStamp,time);
//    NSLog(@"sapce = %d ",sapce);
    [[NSUserDefaults standardUserDefaults] setObject:@(sapce) forKey:@"YZSignTimeSpace"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}



+ (NSString *)getCurrentStringForString:(NSString *)baseString numString:(NSString *)numString{
    
    NSArray *indexArray = @[@"2",@"2",@"3",@"3",@"3",@"3"];
    
    NSMutableArray *numArray = [NSMutableArray array];
    for (int i = 0; i<indexArray.count; i++) {
        NSString *num = indexArray[i];
        NSString * str = [numString substringToIndex:num.intValue];
        numString = [numString substringFromIndex:num.intValue];
        [numArray addObject:@(str.intValue)];
    }

//        NSLog(@"baseString == %@",baseString);
//        NSLog(@"delenumString == %@",delenumString);
//        NSLog(@"numArray == %@",numArray);
    
    NSMutableString *currentString = [NSMutableString string];
    for (int i = 0; i<numArray.count; i++) {
        NSNumber *index = numArray[i];
        NSString *length = indexArray[i];
        NSString * deleteStr = [baseString substringWithRange:NSMakeRange(index.integerValue, length.integerValue)];
        [currentString appendString:deleteStr];
    }
    return currentString;
}


+ (NSString *)qyFunc_getDocumentPath {
    return NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).lastObject;
}

+ (NSString *)qyFunc_getUploadMusicDocumentPath {
    return [NSString stringWithFormat:@"%@/upload/%@/", [NSString qyFunc_getDocumentPath],[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
}



- (NSString *)qyFunc_returnContentWithPrivateChatTypeContent:(NSString *)content from_id:(NSString *)from_id {
    
    if ([from_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        if ([self isEqualToString:kHMD("gift")]) {

            return @"发送一个礼物";
        } else if ([self isEqualToString:kHMD("voice")]) {



            return @"发送一段语音";
        } else if ([self isEqualToString:@"video"]) {

            return @"发送一段视频";
        } else if ([self isEqualToString:kHMD("image")]) {

            return @"发送一张图片";
        } else {
            return content;
        }
    } else {
        if ([self isEqualToString:kHMD("gift")]) {

            return @"收到一个礼物";
        } else if ([self isEqualToString:kHMD("voice")]) {



            return @"收到一段语音";
        } else if ([self isEqualToString:@"video"]) {

            return @"收到一段视频";
        } else if ([self isEqualToString:kHMD("image")]) {

            return @"收到一张图片";
        } else {
            return content;
        }
    }
    
    
    
}

- (UIImage *)qyFunc_defaultCapInsetsResizableImage {
    
    UIImage *image = [QYCLA_Image qyFunc_imageNamed:self];
    CGFloat top = image.size.height * 0.5;
    CGFloat left = image.size.width * 0.5;
    CGFloat bottom = image.size.height * 0.5;
    CGFloat right = image.size.width * 0.5;
    
    UIEdgeInsets edgeInsets = UIEdgeInsetsMake(top, left, bottom, right);
    
    return [image resizableImageWithCapInsets:edgeInsets];
}

- (UIImage *)qyFunc_resizableImageWithCapInsets:(UIEdgeInsets)capInsets {
    
    UIImage *image = [QYCLA_Image qyFunc_imageNamed:self];
    UIEdgeInsets cap = UIEdgeInsetsMake(image.size.height * capInsets.top, image.size.width * capInsets.left, image.size.height * capInsets.bottom, image.size.width * capInsets.right);
    return [image resizableImageWithCapInsets:cap resizingMode:UIImageResizingModeTile];
}


- (NSString *)qyFunc_returnZodicWithBirthDay {
    
    
           
           NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
           
           [formatter setDateStyle:NSDateFormatterMediumStyle];
           
           [formatter setTimeStyle:NSDateFormatterShortStyle];
           
           [formatter setDateFormat:@"yyyy-MM-dd"];

           
           NSTimeZone *timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];


           
           [formatter setTimeZone:timeZone];
     
    
    
        NSDate *date = [formatter dateFromString:self];

           [formatter setDateFormat:@"MM"];



    
           NSInteger month = [[formatter stringFromDate:date] integerValue];
           
           [formatter setDateFormat:@"dd"];



           NSInteger day = [[formatter stringFromDate:date] integerValue];
    
        NSString *astroString = @"魔羯水瓶双鱼白羊金牛双子巨蟹狮子处女天秤天蝎射手魔羯";
           NSString *astroFormat = kHMD("102123444543");

           NSString *result;
           if (month < 1 || month > 12 || day < 1 || day > 31){
               
               return @"白羊座";
           }
           if(month==2 && day>29){
               return @"白羊座";
           }
           else if(month==4 || month==6 || month==9 || month==11) {
               
               if (day>30) {
                   return @"白羊座";
                   
               }
               
           }
           
           result=[NSString stringWithFormat:@"%@",[astroString substringWithRange:NSMakeRange(month*2-(day < [[astroFormat substringWithRange:NSMakeRange((month-1), 1)] intValue] - (-19))*2,2)]];
           return [NSString stringWithFormat:@"%@座",result];

    
}


+ (NSString *)qyFunc_weekdayStringWithDate:(NSString *)datestr {
    
    NSDateFormatter *format = [[NSDateFormatter alloc]init];
    [format setDateFormat:@"yyyy-MM-dd"];
    NSDate *date = [format dateFromString:datestr];
    NSDateComponents *componets = [[NSCalendar autoupdatingCurrentCalendar] components:NSCalendarUnitWeekday fromDate:date];
    NSInteger weekday = [componets weekday];
    NSArray *weekArray = @[@"周日 ",@"周一 ",@"周二 ",@"周三 ",@"周四 ",@"周五 ",@"周六 "];
    NSString *weekStr = weekArray[weekday-1];
    return weekStr;
}

+ (NSString *)qyFunc_returnWeekdayStringWithDate:(NSString *)timeStamp{
    static NSDateFormatter *_formatter;

    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _formatter = [[NSDateFormatter alloc] init];
        [_formatter setDateStyle:NSDateFormatterMediumStyle];
        [_formatter setTimeStyle:NSDateFormatterShortStyle];
        [_formatter setDateFormat:kHMD("yyyy-MM-dd HH:mm")];


        NSTimeZone* timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];


        [_formatter setTimeZone:timeZone];
    });
    NSDate *date1 = [NSDate dateWithTimeIntervalSince1970:[timeStamp integerValue]];
    NSString *time =  [_formatter stringFromDate:date1];
    
    NSArray<NSString *> *times = [time componentsSeparatedByString:@" "];



    NSString *weekDay = [NSString qyFunc_weekdayStringWithDate:times.firstObject];
    return kstrForMat(weekDay, times.lastObject);
}




+ (NSAttributedString *)qyFunc_returnTechnicianPriceAttr:(NSString *)qyParm_technician_coin :(NSString *)qyParm_skill_single_unit{
    return [self qyFunc_returnTechnicianPriceAttr:qyParm_technician_coin coinFont:16 :qyParm_skill_single_unit unitFont:12];
}

+ (NSAttributedString *)qyFunc_returnTechnicianPriceAttr:(NSString *)qyParm_technician_coin coinFont:(float)coinFont :(NSString *)qyParm_skill_single_unit unitFont:(float)unitFont{
    NSMutableAttributedString *attr = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelMediumFont(coinFont),NSForegroundColorAttributeName:kRed2Color} text:qyParm_technician_coin];
    [attr appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelRegularFont(unitFont),NSForegroundColorAttributeName:kTitleColor666} text:[NSString stringWithFormat:@" %@/%@",kCoinNameTechnician,qyParm_skill_single_unit]]];
    return attr;
}

- (NSString *)GetTomorrowDay:(NSString *)aDate {
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat: @"yyyy-MM-dd"];


    NSDate *destDate= [dateFormatter dateFromString:aDate];
    
    NSCalendar *gregorian = [[NSCalendar alloc] initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    NSDateComponents *components = [gregorian components:NSCalendarUnitWeekday | NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:destDate];
    [components setDay:([components day]+1)];
    
    NSDate *beginningOfWeek = [gregorian dateFromComponents:components];
    NSDateFormatter *dateday = [[NSDateFormatter alloc] init];
    [dateday setDateFormat:@"yyyy-MM-dd"];
    return [dateday stringFromDate:beginningOfWeek];
}


+(NSInteger)qyFunc_timeSwitchTimestamp:(NSString *)formatTime andFormatter:(NSString *)format{
    
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    
    [formatter setDateStyle:NSDateFormatterMediumStyle];
    
    [formatter setTimeStyle:NSDateFormatterShortStyle];
    
    [formatter setDateFormat:format]; 
    NSTimeZone* timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];


    
    [formatter setTimeZone:timeZone];
    NSDate* date = [formatter dateFromString:formatTime]; 
    
    
    NSInteger timeSp = [[NSNumber numberWithDouble:[date timeIntervalSince1970]] integerValue];
    return timeSp;
}

- (NSString *)qyFunc_getPriceTwoFloat{
    
    return [NSString stringWithFormat:kHMD("%.2f"), [self doubleValue]];

}




- (NSString *)qyFunc_updateTimeForRow:(NSString *)createTimeString {
    NSTimeInterval currentTime = [[NSDate date] timeIntervalSince1970];
    NSTimeInterval createTime = [createTimeString longLongValue];
    NSTimeInterval time = currentTime - createTime;
    
    NSInteger sec = time/60;
    if (time < 60) {
        return [NSString stringWithFormat:@"%.0f秒前",time];
    }
    if (sec<60) {
        return [NSString stringWithFormat:@"%ld分钟前",sec];
    }
    
    if (sec <= 0) {
        return [NSString stringWithFormat:@"%ld秒前",time];
    }
    
    NSInteger hours = time/3600;
    if (hours<24) {
        return [NSString stringWithFormat:@"%ld小时前",hours];
    }
    NSInteger days = time/3600/24;
    if (days < 30) {
        return [NSString stringWithFormat:@"%ld天前",days];
    }
    NSInteger months = time/3600/24/30;
    if (months < 12) {
        return [NSString stringWithFormat:@"%ld月前",months];
    }
    NSInteger years = time/3600/24/30/12;
    return [NSString stringWithFormat:@"%ld年前",years];
}

+ (NSString *)backRoomId:(NSString *)roomid userId:(NSString *)userId {
    
    return [NSString stringWithFormat:@"%@_%@",roomid,userId];
}




- (NSString *)backHeartValue {
    if (![self qyFunc_inputStringIsPureDigital]) {
        return self;
    }
    CGFloat honey = (CGFloat)self.integerValue/100;
    return [NSString stringWithFormat:@"%.1f", honey];
//    NSInteger honey = self.integerValue;
//    if (honey >= 10000) {
//        NSDecimalNumber *num1 = [NSDecimalNumber decimalNumberWithString:[NSString stringWithFormat:@"%f", honey * 1.0 / 10000]];
//
//
//           NSDecimalNumberHandler *numHandler = [NSDecimalNumberHandler decimalNumberHandlerWithRoundingMode:NSRoundDown scale:1 raiseOnExactness:NO raiseOnOverflow:NO raiseOnUnderflow:NO raiseOnDivideByZero:NO];
//           NSString *str1 = [[num1 decimalNumberByRoundingAccordingToBehavior:numHandler] stringValue];
//        return [NSString stringWithFormat:@"%@w", str1];
//    } else if (honey >= 1000 && honey < 10000) {
//        NSDecimalNumber *num1 = [NSDecimalNumber decimalNumberWithString:[NSString stringWithFormat:@"%f", honey * 1.0 / 1000]];
//
//
//        NSDecimalNumberHandler *numHandler = [NSDecimalNumberHandler decimalNumberHandlerWithRoundingMode:NSRoundDown scale:1 raiseOnExactness:NO raiseOnOverflow:NO raiseOnUnderflow:NO raiseOnDivideByZero:NO];
//
//        NSString *str1 = [[num1 decimalNumberByRoundingAccordingToBehavior:numHandler] stringValue];
//
//        return [NSString stringWithFormat:@"%@k", str1];
//    }
 
}

- (NSString *)zz_addSpace {
    return [NSString stringWithFormat:@" %@ ",self];
}



+ (UIImage *)qyFunc_backMenxinImg :(NSString *)userAgent{
    if (userAgent != nil && userAgent.isNotBlank) {
        if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"]) {

            return kIMAGEMake(kstrForMat(kHMD("icon_menx"), userAgent));

        }
    }
    return kIMAGEMake(kHMD("sweet_talk_new_user_icon"));
}


- (NSString *)qyFunc_AppendGif{
    return [NSString stringWithFormat:@"%@.gif",self];
}



- (BOOL)qyFunc_checkPassword
{
    NSPredicate *pred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", @"^[a-zA-Z0-9]{6,20}"];
    BOOL isMatch = [pred evaluateWithObject:self];
    return isMatch;
}


@end
