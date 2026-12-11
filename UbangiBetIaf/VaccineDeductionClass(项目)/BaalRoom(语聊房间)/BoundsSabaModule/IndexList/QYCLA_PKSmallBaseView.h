
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_PKRoomBaseView.h"
#import "QYCLA_PKBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PKSmallBaseView : UIView

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@property (nonatomic, strong) QYCLA_PKBaseModel *qyParm_resultModel;

@property (copy, nonatomic) NSString *qyParm_pk_id;

@property (strong, nonatomic) QYCLA_PKRoomBaseView *leftView;

@property (strong, nonatomic) QYCLA_PKRoomBaseView *rightView;

- (void)removeSelf;

- (instancetype)initLive;

//- (void)

@end

NS_ASSUME_NONNULL_END
