



#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_EditAlbumModel;
@interface QYCLA_UserDetailModel : NSObject
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_intro;
@property (nonatomic, copy) NSString *user_voice_intro;
@property (nonatomic, copy) NSString *user_voice_intro_duration;
@property (nonatomic, copy) NSString *user_profession;
@property (nonatomic, copy) NSString *user_city;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_constellation;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, assign) YZEUserGenderType gender_type;
@property (nonatomic, strong) NSArray <QYCLA_EditAlbumModel *> *images;

@property (nonatomic, copy) NSString *say_hi_content;
@property (nonatomic, copy) NSString *say_hi_open_flg;

@end



NS_ASSUME_NONNULL_END
