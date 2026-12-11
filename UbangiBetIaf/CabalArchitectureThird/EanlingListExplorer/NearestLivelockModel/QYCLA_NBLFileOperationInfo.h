
#import <Foundation/Foundation.h>
#import "QYCLA_NBLFileTypeManager.h"

@interface QYCLA_NBLFileOperationInfo : NSObject

@property (nonatomic, assign)   NBLFileOperationType qyParm_operationType;
@property (nonatomic, readonly) NSString *qyParm_operationName;
@property (nonatomic, readonly) UIImage  *qyParm_operationIcon;

@end
