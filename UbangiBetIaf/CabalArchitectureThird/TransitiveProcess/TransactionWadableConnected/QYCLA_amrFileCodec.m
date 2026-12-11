
#include "QYCLA_amrFileCodec.h"

typedef unsigned long long u64;
typedef long long s64;
typedef unsigned int u32;
typedef unsigned short u16;
typedef unsigned char u8;
int amrEncodeMode[] = {4750, 5150, 5900, 6700, 7400, 7950, 10200, 12200}; 

u16 readUInt16(char* bis) {
    u16 result = 0;
    result += ((u16)(bis[0])) << 8;
    result += (u8)(bis[1]);
    return result;
}

u32 readUint32(char* bis) {
    u32 result = 0;
    result += ((u32) readUInt16(bis)) << 16;
    bis+=2;
    result += readUInt16(bis);
    return result;
}

s64 readSint64(char* bis) {
    s64 result = 0;
    result += ((u64) readUint32(bis)) << 32;
    bis+=4;
    result += readUint32(bis);
    return result;
}

NSData * fuckAndroid3GP(NSData *data) {
    //http://android.amberfog.com/?p=181
    u32 size = 0; 
    u32 type =0;
    u32 boxSize =0;
    
    char AMR_MAGIC_HEADER[6] = {0x23, 0x21, 0x41, 0x4d, 0x52, 0x0a};
    
    u32 brand =0;
    u32 minorVersion=0;
    
    if (data.length<50) {
        kLog(@"not android 3gp");
        return data;
    }
    char *bis = (char *)[data bytes];
    
    size = readUint32(bis);
    boxSize += 4;
    bis+=4;
    type = readUint32(bis);
    boxSize += 4;
    bis+=4;
    if (type!=0x66747970) {
        kLog(@"not android 3gp");
        return data;
    }
    
    brand = readUint32(bis);
    boxSize += 4;
    bis+=4;
    minorVersion = readUint32(bis);
    boxSize += 4;
    bis+=4;
    int remainSize = (int)(size - boxSize);
    if (remainSize > 0) {
        for (int i = 0; i < remainSize / 4; i++) {
            readUint32(bis);
            bis+=4;
        }
    }
    
    boxSize = 0;
    size = readUint32(bis);
    boxSize += 4;
    bis+=4;
    type = readUint32(bis);
    boxSize += 4;
    bis+=4;
    
    int rawAmrDataLength=(size - boxSize);
    int fullAmrDataLength = 6 + rawAmrDataLength;
    NSMutableData *amrData = [[NSMutableData alloc]initWithCapacity:fullAmrDataLength];
    [amrData appendBytes:AMR_MAGIC_HEADER length:6];
    [amrData appendBytes:bis length:rawAmrDataLength];
    
    return amrData;    
}



const int myround(const double x)
{
	return((int)(x+0.5));
} 

int caclAMRFrameSize(unsigned char frameHeader)
{
	int mode;
	int temp1 = 0;
	int temp2 = 0;
	int frameSize;
	
	temp1 = frameHeader;
	
	temp1 &= 0x78; 
	temp1 >>= 3;
	
	mode = amrEncodeMode[temp1];
	
	temp2 = myround((double)(((double)mode / (double)AMR_FRAME_COUNT_PER_SECOND) / (double)8));
	
	frameSize = myround((double)temp2 + 0.5);
	return frameSize;
}

int ReadAMRFrameFirstData(char* fpamr,int pos,int maxLen, unsigned char frameBuffer[], int* stdFrameSize, unsigned char* stdFrameHeader)
{
    int nPos = 0;
	memset(frameBuffer, 0, sizeof(frameBuffer));
	
    stdFrameHeader[0] = fpamr[pos];nPos++;
    if (pos+nPos >= maxLen) {
        return 0;
    }
	
	*stdFrameSize = caclAMRFrameSize(*stdFrameHeader);
	
	frameBuffer[0] = *stdFrameHeader;
    if ((*stdFrameSize-1)*sizeof(unsigned char)<=0) {
        return 0;
    }
    
    memcpy(&(frameBuffer[1]), fpamr+pos+nPos, (*stdFrameSize-1)*sizeof(unsigned char));
    nPos += (*stdFrameSize-1)*sizeof(unsigned char);
    if (pos+nPos >= maxLen) {
        return 0;
    }
	
	return nPos;
}

int ReadAMRFrameData(char* fpamr,int pos,int maxLen, unsigned char frameBuffer[], int stdFrameSize, unsigned char stdFrameHeader)
{
	int bytes = 0;
    int nPos = 0;
	unsigned char frameHeader; 
	
	memset(frameBuffer, 0, sizeof(frameBuffer));
	
	while(1)
        {
        if (pos+nPos >=maxLen) {
            return 0;
        }
        frameHeader = fpamr[pos+nPos]; nPos++;
		if (frameHeader == stdFrameHeader) break;
        }
	
	frameBuffer[0] = frameHeader;
    if ((stdFrameSize-1)*sizeof(unsigned char)<=0) {
        return 0;
    }
	memcpy(&(frameBuffer[1]), fpamr+pos+nPos, (stdFrameSize-1)*sizeof(unsigned char));
    nPos += (stdFrameSize-1)*sizeof(unsigned char);
    if (pos+nPos >= maxLen) {
        return 0;
    }
    
	return nPos;
}

void WriteWAVEHeader(NSMutableData* fpwave, int nFrame)
{
	char tag[10] = "";
	
	RIFFHEADER riff;
	strcpy(tag, "RIFF");
	memcpy(riff.chRiffID, tag, 4);
	riff.nRiffSize = 4                                     
	+ sizeof(XCHUNKHEADER)               
	+ sizeof(WAVEFORMATX)           
	+ sizeof(XCHUNKHEADER)               
	+ nFrame*160*sizeof(short);    
	strcpy(tag, "WAVE");
	memcpy(riff.chRiffFormat, tag, 4);
    [fpwave appendBytes:&riff length:sizeof(RIFFHEADER)];
	
	XCHUNKHEADER chunk;
	WAVEFORMATX wfx;
	strcpy(tag, "fmt ");
	memcpy(chunk.chChunkID, tag, 4);
	chunk.nChunkSize = sizeof(WAVEFORMATX);
    [fpwave appendBytes:&chunk length:sizeof(XCHUNKHEADER)];
	memset(&wfx, 0, sizeof(WAVEFORMATX));
	wfx.nFormatTag = 1;
	wfx.nChannels = 1; 
	wfx.nSamplesPerSec = 8000; 
	wfx.nAvgBytesPerSec = 16000;
	wfx.nBlockAlign = 2;
	wfx.nBitsPerSample = 16; 
    [fpwave appendBytes:&wfx length:sizeof(WAVEFORMATX)];
	
	strcpy(tag, "data");
	memcpy(chunk.chChunkID, tag, 4);
	chunk.nChunkSize = nFrame*160*sizeof(short);
    [fpwave appendBytes:&chunk length:sizeof(XCHUNKHEADER)];

}

NSData* DecodeAMRToWAVE(NSData* data) {
	NSMutableData* fpwave = nil;
	void * destate;
	int nFrameCount = 0;
	int stdFrameSize;
    int nTemp;
    char bErr = 0;
	unsigned char stdFrameHeader;
	
	unsigned char amrFrame[MAX_AMR_FRAME_SIZE];
	short pcmFrame[PCM_FRAME_SIZE];
	
	if (data.length<=0) {
        return nil;
    }
    
	const char* rfile = [data bytes];
    int maxLen = [data length];
    int pos = 0;
    
    if (strncmp(rfile, AMR_MAGIC_NUMBER, strlen(AMR_MAGIC_NUMBER)))
        {
		data = fuckAndroid3GP(data);
        }
    
    rfile = [data bytes];
    if (strncmp(rfile, AMR_MAGIC_NUMBER, strlen(AMR_MAGIC_NUMBER)))
    {
    return nil;
    }
    
	pos += strlen(AMR_MAGIC_NUMBER);
	
	fpwave = [[NSMutableData alloc]init];
	
	

	destate = Decoder_Interface_init();
	
	memset(amrFrame, 0, sizeof(amrFrame));
	memset(pcmFrame, 0, sizeof(pcmFrame));
    
    nTemp = ReadAMRFrameFirstData(rfile,pos,maxLen, amrFrame, &stdFrameSize, &stdFrameHeader);
    if (nTemp==0) {
        Decoder_Interface_exit(destate);
        return data;
    }
    pos += nTemp;
	
	Decoder_Interface_Decode(destate, amrFrame, pcmFrame, 0);
	nFrameCount++;
    [fpwave appendBytes:pcmFrame length:PCM_FRAME_SIZE*sizeof(short)];

	
	while(1)
        {
		memset(amrFrame, 0, sizeof(amrFrame));
		memset(pcmFrame, 0, sizeof(pcmFrame));
        nTemp = ReadAMRFrameData(rfile,pos,maxLen, amrFrame, stdFrameSize, stdFrameHeader);
        if (!nTemp) {bErr = 1;break;}
        pos += nTemp;
		
		Decoder_Interface_Decode(destate, amrFrame, pcmFrame, 0);
		nFrameCount++;
        [fpwave appendBytes:pcmFrame length:PCM_FRAME_SIZE*sizeof(short)];
        }
	Decoder_Interface_exit(destate);
	
	
        
    NSMutableData *out = [[NSMutableData alloc]init];
	WriteWAVEHeader(out, nFrameCount);
    [out appendData:fpwave];
	return out;
    
}


int ReadPCMFrameData(short speech[], char* fpwave, int nChannels, int nBitsPerSample)
{
	int nRead = 0;
	int x = 0, y=0;
	
	unsigned char  pcmFrame_8b1[PCM_FRAME_SIZE];
	unsigned char  pcmFrame_8b2[PCM_FRAME_SIZE<<1];
	unsigned short pcmFrame_16b1[PCM_FRAME_SIZE];
	unsigned short pcmFrame_16b2[PCM_FRAME_SIZE<<1];
	
    nRead = (nBitsPerSample/8) * PCM_FRAME_SIZE*nChannels;
	if (nBitsPerSample==8 && nChannels==1)
        {
        memcpy(pcmFrame_8b1,fpwave,nRead);
		for(x=0; x<PCM_FRAME_SIZE; x++)
            {
			speech[x] =(short)((short)pcmFrame_8b1[x] << 7);
            }
        }
	else
		if (nBitsPerSample==8 && nChannels==2)
            {
            memcpy(pcmFrame_8b2,fpwave,nRead);
            
			for( x=0, y=0; y<PCM_FRAME_SIZE; y++,x+=2 )
                {
				speech[y] =(short)((short)pcmFrame_8b2[x+0] << 7);
                }
            }
		else
			if (nBitsPerSample==16 && nChannels==1)
                {
                memcpy(pcmFrame_16b1,fpwave,nRead);
                
				for(x=0; x<PCM_FRAME_SIZE; x++)
                    {
					speech[x] = (short)pcmFrame_16b1[x+0];
                    }
                }
			else
				if (nBitsPerSample==16 && nChannels==2)
                    {
                    memcpy(pcmFrame_16b2,fpwave,nRead);
                    
					for( x=0, y=0; y<PCM_FRAME_SIZE; y++,x+=2 )
                        {
						speech[y] = (short)((int)((int)pcmFrame_16b2[x+0] + (int)pcmFrame_16b2[x+1])) >> 1;
                        }
                    }
	
	return nRead;
}

NSData* EncodePCMToAMR(char* data, int maxLen,int nChannels, int nBitsPerSample)
{
    char* oldBuf = data;
    

	short speech[160];
	
	

	int byte_counter, frames = 0, bytes = 0;
	
	

	void *enstate;
	
	

	enum Mode req_mode = MR122;
	int dtx = 0;
	
	

	unsigned char amrFrame[MAX_AMR_FRAME_SIZE];

    NSMutableData* out = [[NSMutableData alloc]init];
	

    [out appendBytes:AMR_MAGIC_NUMBER length:strlen(AMR_MAGIC_NUMBER)];
	
	

	
	enstate = Encoder_Interface_init(dtx);
	
	while(1)
        {
        if ((data-oldBuf+320)>maxLen) {
            break;
        }
		int nRead = ReadPCMFrameData(speech, data, nChannels, nBitsPerSample);
        data += nRead;
        
		
		frames++;
		
		

		byte_counter = Encoder_Interface_Encode(enstate, req_mode, speech, amrFrame, 0);
		
		bytes += byte_counter;
        [out appendBytes:amrFrame length:byte_counter];
        }
	
	Encoder_Interface_exit(enstate);
	
#ifdef DEBUG
#endif
    
	return out;
}

//http://developer.apple.com/library/mac/#documentation/MusicAudio/Reference/CAFSpec/CAF_spec/CAF_spec.html#//apple_ref/doc/uid/TP40001862-CH210-SW1


int SkipCaffHead(char* buf){
    
    if (!buf) {
        return 0;
    }
    char* oldBuf = buf;
    u32 mFileType = readUint32(buf);
    if (0x63616666!=mFileType) {
        return 0;
    }
    buf+=4;
    buf+=2;
    buf+=2;
    
    u32 magics[3] = {0x64657363,0x66726565,0x64617461};
    for (int i=0; i<3; ++i) {
        u32 mChunkType = readUint32(buf);buf+=4;
        if (magics[i]!=mChunkType) {
            return 0;
        }
        
        u32 mChunkSize = readSint64(buf);buf+=8;
        if (mChunkSize<=0) {
            return 0;
        }
        if (i==2) {
            return buf-oldBuf;
        }
        buf += mChunkSize;
        
    }
    
    
    return 1;
}


NSData* EncodeWAVEToAMR(NSData* data, int nChannels, int nBitsPerSample)
{
    NSArray *paths               = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentPath       = [paths objectAtIndex:0];
    kLog(@"documentPath=%@", documentPath);
    
    if (data==nil){
        return nil;
    }
    
    int nPos  = 0;
    char* buf = [data bytes];
    int maxLen = [data length];
    

    nPos += SkipCaffHead(buf);
    if (nPos>=maxLen) {
        return nil;
    }
    
    buf += nPos;
    
    return EncodePCMToAMR(buf,maxLen- nPos,nChannels,nBitsPerSample);
}

