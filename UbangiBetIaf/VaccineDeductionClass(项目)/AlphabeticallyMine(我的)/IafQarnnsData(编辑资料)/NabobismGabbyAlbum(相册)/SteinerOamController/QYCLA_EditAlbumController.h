
#import "QYCLA_ImagePickerController.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_EditAlbumModel;
@interface QYCLA_EditAlbumController : QYCLA_ImagePickerController

@property (nonatomic, copy) void (^qyParm_updateHandler)(NSArray <QYCLA_EditAlbumModel *>*newestArray);

@end

NS_ASSUME_NONNULL_END
