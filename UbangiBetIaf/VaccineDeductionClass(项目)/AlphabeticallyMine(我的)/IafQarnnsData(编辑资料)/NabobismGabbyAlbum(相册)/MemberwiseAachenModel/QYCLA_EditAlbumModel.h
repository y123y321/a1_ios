



typedef NS_ENUM(NSInteger, YZEAlbumPhotoStatus) {
    
    YZEAlbumPhotoReview,
    
    YZEAlbumPhotoSuccess,
    
    YZEAlbumPhotoFail
};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_EditAlbumModel : NSObject

@property (nonatomic, copy) NSString *user_image_id;
@property (nonatomic, copy) NSString *user_image_url;
@property (nonatomic, copy) NSString *user_image_check_flg;
@property (nonatomic, copy) NSString *user_image_check_remark;
@property (nonatomic, assign) YZEAlbumPhotoStatus status;
@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, assign) BOOL isEdit;
@property (nonatomic, assign) BOOL isAdd;
@end

NS_ASSUME_NONNULL_END
