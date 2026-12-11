
#import <Foundation/Foundation.h>
#import "QYCLA_NBLFileTypeManager.h"

@interface QYCLA_NBLEditInfo : NSObject

@property (nonatomic, assign)   NBLEditType qyParm_editType;
@property (nonatomic, readonly) NSString *qyParm_editName;
@property (nonatomic, readonly) UIImage  *qyParm_editIcon;

@end
