
#import <UIKit/UIKit.h>
#import "XZEnumHeader.h"


typedef enum : NSUInteger {
    XZPKRoomStausWait, 
    XZPKRoomStausReady, 
    XZPKRoomStausPKIn,
    XZPKRoomStausWin,
    XZPKRoomStausLose,
    XZPKRoomStausDraw
} XZPKRoomStaus;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PKRoomBaseView : UIView
@property(nonatomic, strong) UIImageView *qyParm_offlineImgView;

@property (strong, nonatomic) UIImageView *qyParm_readyImgView;

@property (strong, nonatomic) UIImageView *qyParm_iconImgView;

@property (strong, nonatomic) UIImageView *qyParm_micClosedImageView;

@property (strong, nonatomic) UILabel *qyParm_nameLab;

@property (assign, nonatomic) XZPKRoomType qyParm_roomType;
@property (assign, nonatomic) XZPKRoomStaus qyParm_roomstaus;


@property (assign, nonatomic) BOOL qyParm_isResult;


- (instancetype)init2 :(BOOL)qyParm_inLive;

@end

NS_ASSUME_NONNULL_END
