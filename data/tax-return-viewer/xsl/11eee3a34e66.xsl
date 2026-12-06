<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="motaTBao_1"/>
	<xsl:param name="motaTBao_2"/>
	<xsl:param name="coquanthuecaptren"/>
	<xsl:param name="coquanthue"/>
	<xsl:param name="kieuTBao"/>
	<xsl:param name="diaDanh"/>
	<br/>
	<!--<div class="box_chuyen_doi" >Văn bản chuyển đổi từ <br/>Văn bản điện tử</div>-->
	<br/>
	
						<br/>
						<table cellpadding="0" cellspacing="0" width="100%">
						<tr style="float:right">
						<td style="float:right">
						<div class="box_mau_so">Mẫu số: <span style="font-weight:bold;">
								<xsl:value-of select="$mauTBao"/>
							</span>
							<br/>
							<span style="font-style: italic;">(Ban hành kèm theo thông tư)
							<br/>
							số 156/2013/TT-BTC ngày
							<br/>
							6/11/2013 của Bộ tài chính</span>
						</div>
						</td>
						</tr>
						</table>
						<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						<span style="text-transform:uppercase"><xsl:value-of select="$coquanthuecaptren"/></span> <br/>
						<span style="font-weight:bold;text-transform:uppercase;font-size:14px;"><xsl:value-of select="$coquanthue"/></span><br/>
						 Số: <xsl:value-of select="$soTBao"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0; ">
					<span style="font-weight:bold;font-size:14px;">CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM</span><br/>
					<span style="font-weight:bold;font-size:14px;">Độc lập-Tự do-Hạnh phúc</span><br/>
					----------oOo----------<br/>
					<i><xsl:value-of select="$diaDanh"/>, Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<p style="font-weight:bold;font-size:14px;"><xsl:value-of select="$kieuTBao"/></p>
					<div style="font-weight:bold;">
					<xsl:value-of select="$motaTBao"/>
					<br/>
					<xsl:value-of select="$motaTBao_1"/>
					<br/>
					<xsl:value-of select="$motaTBao_2"/>
					</div>
				</td>
			</tr>
		</tbody>
	</table>
	
</xsl:template>
  
	<xsl:template match="/">
		<xsl:for-each select="TBaoThueDTu">
			<xsl:variable name="tbThue" select="./TBaoThue"/>
			<xsl:variable name="ttinChung" select="$tbThue/TTinChung"/>
			<xsl:variable name="ndungTBao" select="$tbThue/NDungTBao"/>
			<xsl:call-template name="tbaoHeader">
				<xsl:with-param name="mauTBao" select="'01/KTTT'"/>
				<xsl:with-param name="soTBao" select="$ttinChung/TTinTBaoThue/soTBao"/>
				<xsl:with-param name="ngayTBao" select="$ttinChung/TTinTBaoThue/ngayTBao"/>
				<xsl:with-param name="kieuTBao" select="'THÔNG BÁO'"/>
				<xsl:with-param name="motaTBao" select="'Về việc giải trình, bổ sung thông tin, tài liệu'"/>
				<xsl:with-param name="motaTBao_1" select="''"/>
				<xsl:with-param name="motaTBao_2" select="''"/>
				<xsl:with-param name="coquanthuecaptren" select="$ndungTBao/coQuanCapTren"/>
				<xsl:with-param name="coquanthue" select="$ttinChung/CQT/tenCQT"/>
				<xsl:with-param name="diaDanh" select="$ndungTBao/diaDanh"/>
			</xsl:call-template>
			<div class="content">
			<br/>
			<br/>
				<div style="margin-left:150px;">Kính gửi: <span><xsl:if test="$ttinChung/NNhanTBaoThue/tenNNhan !=''"><xsl:value-of select="$ttinChung/NNhanTBaoThue/tenNNhan"/></xsl:if></span></div>
				<div style="margin-left:150px;">Mã số thuế: <span><xsl:if test="$ttinChung/NNhanTBaoThue/maNNhan !=''"><xsl:value-of select="$ttinChung/NNhanTBaoThue/maNNhan"/></xsl:if></span></div>
				<div style="margin-left:150px;">Địa chỉ nhận thông báo: <span><xsl:if test="$ttinChung/NNhanTBaoThue/diaChiNNhan !=''"><xsl:value-of select="$ttinChung/NNhanTBaoThue/diaChiNNhan"/></xsl:if></span></div>
				<br/>
				<div>
				          
				Căn cứ qui định của pháp luật thuế hiện hành về trách nhiệm của người nộp thuế trong việc cung cấp thông tin theo yêu cầu của cơ quan thuế;
				</div>
				<br/>
				<div>
				          
				Để làm rõ các nội dung:</div>
				<xsl:for-each select="$ndungTBao/LamRoNoiDung/ChiTiet ">
				<div>
				          
					<countNo>
						<xsl:value-of select="position()"/>
					</countNo>.
					<xsl:if test="noiDung !=''">
						<span>
							<xsl:value-of select="noiDung"/>
						</span>
					</xsl:if>
				</div>
				</xsl:for-each>
				<div>
				          
				trong hồ sơ: 
				<xsl:if test="$ndungTBao/trongHoSo !=''">
					<xsl:value-of select="$ndungTBao/trongHoSo"/>
				</xsl:if>;
				</div>
				<br/>
				<div>
				          
				<xsl:if test="$ttinChung/CQT/tenCQT !=''">
					<xsl:value-of select="$ttinChung/CQT/tenCQT"/>
				</xsl:if> đề nghị 
				<xsl:if test="$ttinChung/NNhanTBaoThue/tenNNhan !=''">
						<xsl:value-of select="$ttinChung/NNhanTBaoThue/tenNNhan"/>
				</xsl:if>
				cử đại diện đến làm việc trực tiếp tại cơ quan thuế <span style="font-style: italic;">(hoặc có văn bản)</span> để giải trình và bổ sung thông tin, tài liệu sau đây:
				</div>
				<xsl:for-each select="$ndungTBao/GiaiTrinhBoSung/ChiTiet ">
				<div>
				          
					<countNo>
						<xsl:value-of select="position()"/>
					</countNo>.
					<xsl:if test="taiLieu !=''">
						<span>
							<xsl:value-of select="taiLieu"/>
						</span>
					</xsl:if>
				</div>
				</xsl:for-each>
				<br/>
				<div>
				          
				Thời gian làm việc:
				<xsl:value-of select="substring($ndungTBao/thoiGianLamViec,12,5)"/> giờ, ngày
				<xsl:value-of select="substring($ndungTBao/thoiGianLamViec,9,2)"/>
				tháng
				<xsl:value-of select="substring($ndungTBao/thoiGianLamViec,6,2)"/>
				năm
				<xsl:value-of select="substring($ndungTBao/thoiGianLamViec,1,4)"/>
				</div>
				<div>
				          
				Địa điểm làm việc: 
					<xsl:if test="$ndungTBao/diaDiemLamViec !=''">
						<xsl:value-of select="$ndungTBao/diaDiemLamViec"/>
					</xsl:if>
				</div>
				<div style="font-style: italic;">
				          
				( Hoặc văn bản giải trình, thông tin, tài liệu bổ sung gửi về 
				<xsl:if test="$ttinChung/CQT/tenCQT !=''">
					<span>
						<xsl:value-of select="$ttinChung/CQT/tenCQT"/>
					</span>
				</xsl:if>
				trước ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/hanGiaiTrinh,'dd')"/>, 
				tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/hanGiaiTrinh,'mm')"/>, 
				năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/hanGiaiTrinh,'yyyy')"/>)
				</div>
				<br/>
				<div>
				          
				Nếu có vướng mắc, đề nghị người nộp thuế liên hệ với cơ quan thuế 
				<xsl:if test="$ttinChung/CQT/tenCQT !=''">
					<span>
						<xsl:value-of select="$ttinChung/CQT/tenCQT"/>
					</span>
				</xsl:if>
				theo số điện thoại: 
				<xsl:if test="$ndungTBao/soDienThoai !=''">
					<xsl:value-of select="$ndungTBao/soDienThoai"/>
				</xsl:if>, 
				địa chỉ: 
				<xsl:if test="$ndungTBao/diaChi !=''">
					<xsl:value-of select="$ndungTBao/diaChi"/>
				</xsl:if>
				</div>
				<br/>
				<div>
				          
				<xsl:if test="$ttinChung/CQT/tenCQT !=''">
					<xsl:value-of select="$ttinChung/CQT/tenCQT"/>
				</xsl:if>
				thông báo để 
				<xsl:if test="$ttinChung/NNhanTBaoThue/tenNNhan !=''">
					<xsl:value-of select="$ttinChung/NNhanTBaoThue/tenNNhan"/>
				</xsl:if>
				được biết và thực hiện./.
				</div>
				<br/>
				<table style="page-break-inside: avoid;width:100%">
				<tr>
				<td style="width:40%;padding-left:50px;"><span style="font-style:italic;font-weight:bold">Nơi nhận:</span><br/>
				<xsl:for-each select="$ndungTBao/NoiNhan/CTietNoiNhan">
				- <xsl:value-of select="tenNoiNhan"/><br/>
				</xsl:for-each>
				- Lưu VT,
				<xsl:for-each select="$ndungTBao/NoiNhan/CTietLuu">
				 <xsl:value-of select="luu"/><br/>
				</xsl:for-each>
				</td>
				<td style="width:60%;text-align:center;">
				<xsl:if test="$ndungTBao/TTinKy/hThucKy !=''">
				<xsl:if test="$ndungTBao/TTinKy/hThucKy = '01'">
				<span style="font-weight:bold;text-transform:uppercase;">KT: <xsl:value-of select="$ndungTBao/TTinKy/chucDanhCBTUyQuyen"/></span><br/>
				</xsl:if>
				</xsl:if>
				<xsl:if test="$ndungTBao/TTinKy/chucDanhCBTKy !=''">
				<span style="font-weight:bold;text-transform:uppercase;"><xsl:value-of select="$ndungTBao/TTinKy/chucDanhCBTKy"/></span><br/>
				(Ký, ghi rõ họ tên và đóng dấu)
				</xsl:if> 
				<br/>
				<br/>
				<xsl:value-of select="$ndungTBao/TTinKy/tenCBTKy"/>
				</td>
				</tr>
				</table>
			</div>
			<br/>
		<br/>
		<br/>
		<br/>
		</xsl:for-each>
		
		
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		<!--<table  style="page-break-inside: avoid;" border="1" width="100%" cellpadding="10" >
		<tr>
		<td style="border: 1px solid">
		<table cellpadding="10"  width="100%">
		<tr>
		<td style="float:left;padding-left:25px;"><div style="font-weight:bold;">Cục thuế Tỉnh...</div>
		<div>Số: ............................../CĐ-HC</div>
		</td>
		<td style="float:center;padding-right:25px;text-align:center;" width="60%">
		<div>Ngày chuyển đổi: ........../........../............</div>
		<div style="font-weight:bold">Thông tin người chuyển đổi</div>
		<div style="font-weight:bold;text-transform: uppercase;">Chi cục trưởng</div>
		<div style="font-style:italic;font-size:13px;">(Ký tên và đóng dấu)</div>
		<br/>
		<div>Nguyen Van A</div>
		</td>
		</tr>
		</table>
		<br/>
		<br/>
		<br/>
		<br/>
		</td>
		</tr>
		</table>-->
		
	</xsl:template>
</xsl:stylesheet>