
#import <UIKit/UIKit.h>
#import "QYCLA_NBLFileTypeManager.h"

@protocol NBLFileOperationMenuDelegate <NSObject>

- (void)choseOperationType:(NBLFileOperationType)type;

@end


@interface QYCLA_NBLFileOperationMenu : UIView

@property (nonatomic, weak) id<NBLFileOperationMenuDelegate> delegate;

@end
