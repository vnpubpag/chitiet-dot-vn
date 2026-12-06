<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">		
		<xsl:include href="../common/common.xls"/>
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
			<xsl:with-param name="mauTBao" select="'07/QLN'"/>
			<xsl:with-param name="soTBao" select="$ttinChung/TTinTBaoThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$ttinChung/TTinTBaoThue/ngayTBao"/>
			<xsl:with-param name="kieuTBao" select="'THÔNG BÁO'"/>
			<xsl:with-param name="motaTBao" select="'Tiền thuế nợ, tiền phạt và tiền chậm nộp'"/>
			<xsl:with-param name="motaTBao_1" select="''"/>
			<xsl:with-param name="motaTBao_2" select="''"/>
			<xsl:with-param name="coquanthuecaptren" select="$ndungTBao/coQuanCapTren"/>
			<xsl:with-param name="coquanthue" select="$ttinChung/CQT/tenCQT"/>
			<xsl:with-param name="diaDanh" select="$ndungTBao/diaDanh"/>
			</xsl:call-template>
			<xsl:variable name="PLuc" select="TBaoThue/PLuc"/>
			<html>
				<body>
					<div class="content">
						<div>
						          Cơ quan thuế thông báo đến:
						<xsl:if test="$ttinChung/NNhanTBaoThue/tenNNhan !=''">
							<span>
								<xsl:value-of select="$ttinChung/NNhanTBaoThue/tenNNhan"/>
							</span>
						</xsl:if>
						</div>	
						<div>
						          Mã số thuế:
						<xsl:if test="$ttinChung/NNhanTBaoThue/maNNhan !=''">
							<span>
								<xsl:value-of select="$ttinChung/NNhanTBaoThue/maNNhan"/>
							</span>
						</xsl:if>
						</div>	
						<div>
						         
						Địa chỉ nhận thông báo:
						<xsl:if test="$ttinChung/NNhanTBaoThue/diaChiNNhan !=''">
							<span>
								<xsl:value-of select="$ttinChung/NNhanTBaoThue/diaChiNNhan"/>
							</span>
						</xsl:if>
						</div>
						<div>
						          Căn cứ dữ liệu tại cơ quan thuế về tình hình kê khai và nộp thuế vào ngân sách nhà nước,
						<xsl:if test="$ttinChung/NNhanTBaoThue/tenNNhan !=''">
							<span>
								<xsl:value-of select="$ttinChung/NNhanTBaoThue/tenNNhan"/>
							</span>
						</xsl:if>
						chưa nộp đủ số tiền thuế, tiền phạt và tiền chậm nộp (sau đây gọi chung là số tiền) như sau:
						</div>
						<div>
						          1. Tổng số tiền chưa nộp NSNN tính đến 
							ngày
							<xsl:value-of select="substring($ndungTBao/SoTienChuaNop/ngayADinhSTienChuaNop,9,2)"/>
							tháng
							<xsl:value-of select="substring($ndungTBao/SoTienChuaNop/ngayADinhSTienChuaNop,6,2)"/>
							năm
							<xsl:value-of select="substring($ndungTBao/SoTienChuaNop/ngayADinhSTienChuaNop,1,4)"/>
							là:
							<xsl:if test="$ndungTBao/SoTienChuaNop/tongSoTienChuaNop !=''">
								<span>
									<xsl:value-of select="ihtkk:formatNumber($ndungTBao/SoTienChuaNop/tongSoTienChuaNop)"/>
								</span>
							</xsl:if>
							đồng. Trong đó:
						</div>
						<div>
						          1.1. Số tiền chưa nộp NSNN tính đến 
						ngày
						<xsl:value-of select="substring($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/ngayADinhNoThangDonDoc-2,9,2)"/>
						tháng
						<xsl:value-of select="substring($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/ngayADinhNoThangDonDoc-2,6,2)"/>
						năm
						<xsl:value-of select="substring($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/ngayADinhNoThangDonDoc-2,1,4)"/>
						là:
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/tongTienNoThangDonDoc-2 !=''">
							<span>
								<xsl:value-of select="ihtkk:formatNumber($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/tongTienNoThangDonDoc-2)"/>
							</span>
						</xsl:if>
						đồng, trong đó:
						</div>
						<div>
						          - Số tiền thuế, tiền phạt:
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/soTienThuePhatThangDonDoc-2 !=''">
							<span>
								<xsl:value-of select="ihtkk:formatNumber($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/soTienThuePhatThangDonDoc-2)"/>
							</span>
						</xsl:if>
						đồng.
						</div>
						<div>
						          - Số tiền chậm nộp:
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/soTienChamNopThangDonDoc-3 !=''">
							<span>
								<xsl:value-of select="ihtkk:formatNumber($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc-2/soTienChamNopThangDonDoc-3)"/>
							</span>
						</xsl:if>
						đồng.
						</div>
						<div>
						          1.2. Số tiền phát sinh từ
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/tuNgayADinhNoThangDonDoc !=''">
							<span>
								<xsl:value-of select="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/tuNgayADinhNoThangDonDoc"/>
							</span>
						</xsl:if>
						đến
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/denNgayADinhNoThangDonDoc !=''">
							<span>
								<xsl:value-of select="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/denNgayADinhNoThangDonDoc"/>
							</span>
						</xsl:if>
						chưa nộp NSNN là:
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/tongTienNoThangDonDoc !=''">
							<span>
								<xsl:value-of select="ihtkk:formatNumber($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/tongTienNoThangDonDoc)"/>
							</span>
						</xsl:if>
						đồng, trong đó:
						</div>
						<div>
						          - Số tiền thuế, tiền phạt:
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/soTienThuePhatThangDonDoc !=''">
							<span>
								<xsl:value-of select="ihtkk:formatNumber($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/soTienThuePhatThangDonDoc)"/>
							</span>
						</xsl:if>
						đồng.
						<br/>
						          - Số tiền chậm nộp:
						<xsl:if test="$ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/soTienChamNopThangDonDoc !=''">
							<span>
								<xsl:value-of select="ihtkk:formatNumber($ndungTBao/SoTienChuaNop/KhoanNoThangDonDoc/soTienChamNopThangDonDoc)"/>
							</span>
						</xsl:if>
						đồng.
						</div>
						<div>
						          2. Số tiền quá hạn nộp phải thực hiện cưỡng chế nợ thuế là:
						<xsl:if test="$ndungTBao/soTienQuaHanCChe !=''">
							<span>
								<xsl:value-of select="ihtkk:formatNumber($ndungTBao/soTienQuaHanCChe)"/>
							</span>
						</xsl:if>
						đồng.
						</div>
						<div>
						          Đề nghị người nộp thuế nộp ngay số tiền nêu tại điểm 1 vào NSNN.
						</div>
						<div>
						          Nếu có vướng mắc, đề nghị người nộp thuế liên hệ với cơ quan thuế theo địa chỉ:
						<xsl:if test="$ndungTBao/ThongTinCQT/diaChi !=''">
							<span>
								<xsl:value-of select="$ndungTBao/ThongTinCQT/diaChi"/>
							</span>
						</xsl:if>
						</div>
						<div>
						          Bộ phận liên hệ:
						<xsl:if test="$ndungTBao/ThongTinCQT/boPhanLienHe !=''">
							<span>
								<xsl:value-of select="$ndungTBao/ThongTinCQT/boPhanLienHe"/>
							</span>
						</xsl:if>
						</div>
						<div>
						          Số điện thoại:
						<xsl:if test="$ndungTBao/ThongTinCQT/soDienThoai !=''">
							<span>
								<xsl:value-of select="$ndungTBao/ThongTinCQT/soDienThoai"/>
							</span>
						</xsl:if>
						</div>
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
						<br/>
						<br/>
						<br/>			
					</div>
				</body>
			</html>
		</xsl:for-each>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>