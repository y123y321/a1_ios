
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, NBLFileType) {
    kNBLFileTypeJPG, 
    kNBLFileTypeJPEG,
    kNBLFileTypePNG, 
    kNBLFileTypeGIF, 
    kNBLFileTypeBMP, 
    
    kNBLFileTypeRAR, 
    kNBLFileTypeZIP, 
    
    kNBLFileTypeXML, 
    kNBLFileTypeHTML,
    kNBLFileTypeASPX,
    kNBLFileTypeCSS, 
    kNBLFileTypeJS,  
    
    kNBLFileTypeTXT, 
    kNBLFileTypePDF, 
    kNBLFileTypeDOC, 
    
    kNBLFileTypeMP3, 
    kNBLFileTypeWMA, 
    kNBLFileTypeAAC, 
    kNBLFileTypeM4A, 
    
    kNBLFileTypeM4V, 
    kNBLFileTypeMP4, 
    kNBLFileTypeMOV, 
    kNBLFileTypeWMV, 
    kNBLFileTypeAVI, 
    
    kNBLFileTypeUnknown,
    
};


typedef NS_ENUM(NSInteger, NBLFileOperationType) {
    kNBLFileOperationTypeShowList,
    kNBLFileOperationTypeShowGallery,
    kNBLFileOperationTypeEdit,
    kNBLFileOperationTypeSort,
};


typedef NS_ENUM(NSInteger, NBLEditType) {
    kNBLEditTypeCopy,
    kNBLEditTypeCut,
    kNBLEditTypeRename,
    kNBLEditTypeDelete,
};

@interface QYCLA_NBLFileTypeManager : NSObject

+ (NBLFileType)parseFileType:(NSString *)extension;

+ (UIImage *)searchFileLogoWithFileType:(NBLFileType)fileType;

@end
