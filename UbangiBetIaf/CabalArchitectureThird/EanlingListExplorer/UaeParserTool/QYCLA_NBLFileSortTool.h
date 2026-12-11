
#import <Foundation/Foundation.h>
#import "QYCLA_NBLSortOperationInfo.h"
#import "QYCLA_NBLFileInfo.h"

@interface QYCLA_NBLFileSortTool : NSObject

+ (NSArray<QYCLA_NBLFileInfo *> *)sortFileWithSortInfo:(QYCLA_NBLSortOperationInfo *)sortInfo fileArr:(NSArray<QYCLA_NBLFileInfo *> *)fileArr;

@end
