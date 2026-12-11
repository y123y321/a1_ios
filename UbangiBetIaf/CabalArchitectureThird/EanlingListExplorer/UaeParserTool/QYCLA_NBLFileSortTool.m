
#import "QYCLA_NBLFileSortTool.h"

@implementation QYCLA_NBLFileSortTool

+ (NSArray<QYCLA_NBLFileInfo *> *)sortFileWithSortInfo:(QYCLA_NBLSortOperationInfo *)sortInfo fileArr:(NSArray<QYCLA_NBLFileInfo *> *)fileArr
{
    NSArray *resultFileArr = [fileArr sortedArrayUsingComparator:^NSComparisonResult(QYCLA_NBLFileInfo *firstFile, QYCLA_NBLFileInfo *secondFile) {
        NSDictionary *firstFileInfo = [[NSFileManager defaultManager] attributesOfItemAtPath:firstFile.filePath
                                                                                       error:nil];
        NSDictionary *secondFileInfo = [[NSFileManager defaultManager] attributesOfItemAtPath:secondFile.filePath
                                                                                        error:nil];
        
        NSFileAttributeKey attributeKey = nil;
        switch (sortInfo.qyParm_sortCategory) {
            case kNBLSortCategoryFileSize:
                attributeKey = NSFileSize;
                break;
                
            case kNBLSortCategoryFileType:
                attributeKey = NSFileType;
                break;
                
            case kNBLSortCategoryModifyDate:
                attributeKey = NSFileModificationDate;
                break;
                
            default:
                break;
        }
        
        id firstData = [firstFileInfo objectForKey:attributeKey];
        id secondData = [secondFileInfo objectForKey:attributeKey];

        if (sortInfo.qyParm_sortCategory == kNBLSortCategoryFileName) {
            firstData = firstFile.fileName;
            secondData = secondFile.fileName;
        }
        
        if (sortInfo.qyParm_sortOrder == kNBLSortOrderUp) {
            return [firstData compare:secondData];
        } else {
            return [secondData compare:firstData];
        }
    }];
    
    return resultFileArr;
}

@end
