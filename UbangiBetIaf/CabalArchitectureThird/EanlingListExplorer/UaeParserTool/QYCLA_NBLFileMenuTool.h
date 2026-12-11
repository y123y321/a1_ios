
#import <Foundation/Foundation.h>
#import "QYCLA_NBLFileOperationMenu.h"

@protocol NBLFileMenuToolDelegate <NSObject>

- (void)choseMenuType:(NBLFileOperationType)type;

@end

@interface QYCLA_NBLFileMenuTool : NSObject

+ (instancetype)sharedTool;
- (void)showWithDelegate:(id<NBLFileMenuToolDelegate>)delegate;
- (void)destoryMenu;

@end
