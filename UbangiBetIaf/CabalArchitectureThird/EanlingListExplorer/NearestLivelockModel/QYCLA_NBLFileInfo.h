
#import <Foundation/Foundation.h>
#import "QYCLA_NBLFileTypeManager.h"

@interface QYCLA_NBLFileInfo : NSObject

@property (nonatomic, copy)   NSString    *fileName;
@property (nonatomic, copy)   NSString    *filePath;
@property (nonatomic, assign) BOOL        qyParm_isFolder;
@property (nonatomic, assign) NBLFileType fileType;

@end
