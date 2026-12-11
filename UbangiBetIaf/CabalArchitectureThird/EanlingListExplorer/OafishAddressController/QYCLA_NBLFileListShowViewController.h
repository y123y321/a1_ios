
#import <UIKit/UIKit.h>
#import "QYCLA_NBLFileTypeManager.h"

@protocol NBLFileListShowViewControllerDelegate<NSObject>

- (void)pasteWithEditType:(NBLEditType)qyParm_editType destPath:(NSString *)destPath;

@end

@interface QYCLA_NBLFileListShowViewController : UIViewController

@property (nonatomic, weak) id<NBLFileListShowViewControllerDelegate> delegate;

@property (nonatomic, copy) NSString *qyParm_currentLocation;

@property (nonatomic, assign) NBLEditType qyParm_editType;

@end
