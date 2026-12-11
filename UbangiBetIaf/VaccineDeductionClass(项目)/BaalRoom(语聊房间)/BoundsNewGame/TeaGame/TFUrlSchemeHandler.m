//
//  TFUrlSchemeHandler.m
//  QYPUCT
//
//  Created by panda on 6/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFUrlSchemeHandler.h"
#import <MobileCoreServices/MobileCoreServices.h>


@interface TFUrlSchemeHandler()
@property (nonatomic,strong) NSMutableArray *hashTable;
@end

@implementation TFUrlSchemeHandler

//初始化 webview -> 请求页面 -> 下载数据 -> 解析HTML -> 请求 js/css 资源 -> dom 渲染 -> 解析 JS 执行 -> JS 请求数据 -> 解析渲染 -> 下载渲染图片

-(void)webView:(WKWebView *)webView startURLSchemeTask:(id<WKURLSchemeTask>)urlSchemeTask{
       
    /// 优先加载本地资源，本地没有加载网络资源化
       NSString *urlString = urlSchemeTask.request.URL.absoluteString;
    
    if ([NSString isBlankString:urlString]){
        [urlSchemeTask didFinish];
    }
    
    // 获取系统版本 ios13才特殊处理防止post崩溃
        NSString *versionNum = [[UIDevice currentDevice] systemVersion];
        if ([versionNum containsString:@"13."]) {
            SEL selector = sel_registerName("_setLoadResourcesSerially:");
            id webViewClass = NSClassFromString(@"WebView");
            if ([webViewClass respondsToSelector:selector]) {
        #pragma clang diagnostic push
        #pragma clang diagnostic ignored "-Warc-performSelector-leaks"
                [webViewClass performSelector:selector withObject:@NO];
        #pragma clang diagnostic pop
            }
        }
    [self.hashTable addObject:urlSchemeTask];

//    NSLog(@"拦截到请求的URL：%@", urlString);
       NSString *fileName = [urlString lastPathComponent];
       NSString *markStrig = [NSString stringWithFormat:@"%@/",NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject];
       NSRange range = [urlString rangeOfString:markStrig];
       if (range.location != NSNotFound) {
           fileName = [urlString substringFromIndex:range.location];
       }
       NSString *mainBundlePath = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
       NSString *htmlPath = [mainBundlePath stringByAppendingFormat:@"/"];
       NSString *filePath = [htmlPath stringByAppendingFormat:@"%@",fileName];
       NSFileManager *fileManager = [NSFileManager defaultManager];
       NSLog(@"filePath === %@",filePath);
    
       /// 判断文件是否存在
       if ([fileManager fileExistsAtPath:filePath]) {
           
           NSData *data = [NSData dataWithContentsOfFile:filePath];
           
           NSString *mimeType = [self getMimeTypeWithFilePath:filePath];
           NSURLResponse *response = [[NSURLResponse alloc] initWithURL:urlSchemeTask.request.URL MIMEType:mimeType expectedContentLength:data.length textEncodingName:nil];
           [urlSchemeTask didReceiveResponse:response];
           [urlSchemeTask didReceiveData:data];
           [urlSchemeTask didFinish];
           
           NSLog(@"mimeType == %@ 缓存的URL：%@",mimeType,urlString);

       } else {
           
           NSString *schemeUrl = urlSchemeTask.request.URL.absoluteString;
           NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:[NSURL URLWithString:schemeUrl]];
           NSURLSessionConfiguration *config = [NSURLSessionConfiguration defaultSessionConfiguration];
           NSURLSession *session = [NSURLSession sessionWithConfiguration:config];
           NSURLSessionDataTask *dataTask = [session dataTaskWithRequest:request completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
               
                   if (response) {
                       [urlSchemeTask didReceiveResponse:response];
                   } else {
                       NSURLResponse *response = [[NSURLResponse alloc] initWithURL:urlSchemeTask.request.URL MIMEType:@"未知类型" expectedContentLength:data.length textEncodingName:nil];
                       [urlSchemeTask didReceiveResponse:response];
                   }
                   [urlSchemeTask didReceiveData:data];
                   NSLog(@"response.MIMEType == %@ 拦截到请求的URL：%@ data == %@",response.MIMEType,urlString,data);
                   //存数据
                   if ([urlString hasSuffix:@".js"] || [urlString hasSuffix:@".css"] || [urlString hasSuffix:@".png"]){
                       [data writeToFile:filePath atomically:YES];
                   }
                   if (error) {
                       [urlSchemeTask didFailWithError:error];
                   } else {
                       [urlSchemeTask didFinish];
                   }
         
           }];
           [dataTask resume];
       }
    
}

- (void)webView:(nonnull WKWebView *)webView stopURLSchemeTask:(nonnull id<WKURLSchemeTask>)urlSchemeTask { 
    if ([self.hashTable containsObject:urlSchemeTask]){
        [self.hashTable removeObject:urlSchemeTask];
    }
}




////根据路径获取MIMEType
- (NSString *)getMimeTypeWithFilePath:(NSString *)filePath {
    CFStringRef pathExtension = (__bridge_retained CFStringRef)[filePath pathExtension];
    CFStringRef type = UTTypeCreatePreferredIdentifierForTag(kUTTagClassFilenameExtension, pathExtension, NULL);
    CFRelease(pathExtension);
    
    //The UTI can be converted to a mime type:
    NSString *mimeType = (__bridge_transfer NSString *)UTTypeCopyPreferredTagWithClass(type, kUTTagClassMIMEType);
    if (type != NULL)
        CFRelease(type);
    
    return mimeType;
}
-(NSMutableArray *)hashTable{
    if (!_hashTable){
        _hashTable = [NSMutableArray array];
    }
    return _hashTable;
}
@end
