
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PartyGameDetailView : UIView
@property(nonatomic, strong) NSString *roomId;
@property(nonatomic, strong) NSString *gameId;
- (void)setDataText:(NSString *)title :(NSString *)content;

@end

NS_ASSUME_NONNULL_END
