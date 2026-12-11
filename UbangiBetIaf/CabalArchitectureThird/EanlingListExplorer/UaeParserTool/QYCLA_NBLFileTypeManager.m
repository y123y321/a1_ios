
#import "QYCLA_NBLFileTypeManager.h"

@implementation QYCLA_NBLFileTypeManager

+ (NBLFileType)parseFileType:(NSString *)extension
{
    NBLFileType fileType;
    
    extension = [extension lowercaseString];
    
    if ([extension isEqualToString:kHMD("jpg")] || [extension isEqualToString:kHMD("JPG")]) {

        fileType = kNBLFileTypeJPG;
    } else if ([extension isEqualToString:kHMD("jpeg")] || [extension isEqualToString:kHMD("JPEG")]) {

        fileType = kNBLFileTypeJPEG;
    } else if ([extension isEqualToString:kHMD("png")] || [extension isEqualToString:kHMD("PNG")]) {

        fileType = kNBLFileTypePNG;
    } else if ([extension isEqualToString:kHMD("gif")] || [extension isEqualToString:kHMD("GIF")]) {

        fileType = kNBLFileTypeGIF;
    } else if ([extension isEqualToString:kHMD("bmp")] || [extension isEqualToString:kHMD("BMP")]) {

        fileType = kNBLFileTypeBMP;
    } else if ([extension isEqualToString:kHMD("rar")] || [extension isEqualToString:kHMD("RAR")]) {

        fileType = kNBLFileTypeRAR;
    } else if ([extension isEqualToString:kHMD("zip")] || [extension isEqualToString:kHMD("ZIP")]) {

        fileType = kNBLFileTypeZIP;
    } else if ([extension isEqualToString:kHMD("xml")] || [extension isEqualToString:kHMD("XML")]) {

        fileType = kNBLFileTypeXML;
    } else if ([extension isEqualToString:kHMD("html")] || [extension isEqualToString:kHMD("HTML")]) {

        fileType = kNBLFileTypeHTML;
    } else if ([extension isEqualToString:kHMD("aspx")] || [extension isEqualToString:kHMD("ASPX")]) {

        fileType = kNBLFileTypeASPX;
    } else if ([extension isEqualToString:kHMD("css")] || [extension isEqualToString:kHMD("CSS")]) {

        fileType = kNBLFileTypeCSS;
    } else if ([extension isEqualToString:@"js"] || [extension isEqualToString:@"JS"]) {

        fileType = kNBLFileTypeJS;
    } else if ([extension isEqualToString:kHMD("txt")] || [extension isEqualToString:kHMD("TXT")]) {

        fileType = kNBLFileTypeTXT;
    } else if ([extension isEqualToString:kHMD("pdf")] || [extension isEqualToString:kHMD("PDF")]) {

        fileType = kNBLFileTypePDF;
    } else if ([extension isEqualToString:kHMD("doc")] || [extension isEqualToString:kHMD("DOC")]) {

        fileType = kNBLFileTypeDOC;
    } else if ([extension isEqualToString:@"mp3"] || [extension isEqualToString:kHMD("MP3")]) {

        fileType = kNBLFileTypeMP3;
    } else if ([extension isEqualToString:kHMD("wma")] || [extension isEqualToString:kHMD("WMA")]) {

        fileType = kNBLFileTypeWMA;
    } else if ([extension isEqualToString:kHMD("aac")] || [extension isEqualToString:kHMD("AAC")]) {

        fileType = kNBLFileTypeAAC;
    } else if ([extension isEqualToString:kHMD("m4a")] || [extension isEqualToString:kHMD("M4A")]) {

        fileType = kNBLFileTypeM4A;
    } else if ([extension isEqualToString:kHMD("m4v")] || [extension isEqualToString:kHMD("M4V")]) {

        fileType = kNBLFileTypeM4V;
    } else if ([extension isEqualToString:kHMD("mp4")] || [extension isEqualToString:kHMD("MP4")]) {

        fileType = kNBLFileTypeMP4;
    } else if ([extension isEqualToString:kHMD("mov")] || [extension isEqualToString:kHMD("MOV")]) {

        fileType = kNBLFileTypeMOV;
    } else if ([extension isEqualToString:kHMD("wmv")] || [extension isEqualToString:kHMD("WMV")]) {

        fileType = kNBLFileTypeWMV;
    } else if ([extension isEqualToString:kHMD("avi")] || [extension isEqualToString:kHMD("AVI")]) {

        fileType = kNBLFileTypeAVI;
    } else {
        fileType = kNBLFileTypeUnknown;
    }

    return fileType;
}


+ (UIImage *)searchFileLogoWithFileType:(NBLFileType)fileType
{
    NSString *fileTypeStr = nil;
    switch (fileType) {
        case kNBLFileTypeJPG:
            fileTypeStr = kHMD("jpg");

            break;
            
        case kNBLFileTypeJPEG:
            fileTypeStr = kHMD("jpeg");

            break;
            
        case kNBLFileTypePNG:
            fileTypeStr = kHMD("png");

            break;
            
        case kNBLFileTypeGIF:
            fileTypeStr = kHMD("gif");

            break;
            
        case kNBLFileTypeBMP:
            fileTypeStr = kHMD("bmp");

            break;
            
        case kNBLFileTypeRAR:
            fileTypeStr = kHMD("rar");

            break;
            
        case kNBLFileTypeZIP:
            fileTypeStr = kHMD("zip");

            break;
            
        case kNBLFileTypeXML:
            fileTypeStr = kHMD("xml");

            break;
            
        case kNBLFileTypeHTML:
            fileTypeStr = kHMD("html");

            break;
            
        case kNBLFileTypeASPX:
            fileTypeStr = kHMD("aspx");

            break;
            
        case kNBLFileTypeCSS:
            fileTypeStr = kHMD("css");

            break;
            
        case kNBLFileTypeJS:
            fileTypeStr = @"js";

            break;
            
        case kNBLFileTypeTXT:
            fileTypeStr = kHMD("txt");

            break;
            
        case kNBLFileTypePDF:
            fileTypeStr = kHMD("pdf");

            break;
            
        case kNBLFileTypeDOC:
            fileTypeStr = kHMD("doc");

            break;
            
        case kNBLFileTypeMP3:
            fileTypeStr = @"mp3";

            break;
            
        case kNBLFileTypeWMA:
            fileTypeStr = kHMD("wma");

            break;
            
        case kNBLFileTypeAAC:
            fileTypeStr = kHMD("aac");

            break;
            
        case kNBLFileTypeM4A:
            fileTypeStr = kHMD("m4a");

            break;
            
        case kNBLFileTypeM4V:
            fileTypeStr = kHMD("m4v");

            break;
            
        case kNBLFileTypeMP4:
            fileTypeStr = kHMD("mp4");

            break;
            
        case kNBLFileTypeMOV:
            fileTypeStr = kHMD("mov");

            break;
            
        case kNBLFileTypeWMV:
            fileTypeStr = kHMD("wmv");

            break;
            
        case kNBLFileTypeAVI:
            fileTypeStr = kHMD("avi");

            break;
            
        case kNBLFileTypeUnknown:
            fileTypeStr = @"file";

            break;
            
        default:
            break;
    }
    NSString *tmpStr = [NSString stringWithFormat:@"icon.bundle/%@", fileTypeStr];
    return [UIImage imageNamed:tmpStr];
}

@end
