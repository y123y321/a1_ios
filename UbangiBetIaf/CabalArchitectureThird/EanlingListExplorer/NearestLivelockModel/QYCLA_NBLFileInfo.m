
#import "QYCLA_NBLFileInfo.h"

@implementation QYCLA_NBLFileInfo

- (void)setFilePath:(NSString *)filePath
{
    _filePath = filePath;
    _fileType = [QYCLA_NBLFileTypeManager parseFileType:filePath.pathExtension];
}

@end
