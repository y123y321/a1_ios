
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PartyGameEditVC : UIViewController

@property(nonatomic, copy) void (^reloadData)(void);
@property(nonatomic, strong) NSString *roomId;
@property(nonatomic, strong) NSString *qyParm_requestKey;
@property(nonatomic, strong) NSString *gameId;
@property(nonatomic, strong) NSString *title1;
@property(nonatomic, strong) NSString *title2;

@end

NS_ASSUME_NONNULL_END
