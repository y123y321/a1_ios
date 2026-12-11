



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_GifFaceModel;


@interface QYCLA_GifFaceModel : NSObject
@property (nonatomic, copy) NSString *seat_emoticon_name;
@property (nonatomic, copy) NSString *seat_emoticon_icon;
@property (nonatomic, copy) NSString *seat_emoticon_id;
@property (nonatomic, copy) NSString *seat_emoticon_gif;

@property (nonatomic, copy) NSString *nobility_name;
@property (nonatomic, copy) NSString *nobility_show_flg;
@property (nonatomic, copy) NSString *nobility_flg;
@end

@interface YZEGifFaceTotalModel : NSObject
@property (nonatomic, assign) int rowCount;
@property (nonatomic, assign) int itemCountPerRow;
@property (nonatomic, assign) BOOL needBackDelete;

@property (nonatomic, strong) NSArray <QYCLA_GifFaceModel *>*items;

@end

NS_ASSUME_NONNULL_END
