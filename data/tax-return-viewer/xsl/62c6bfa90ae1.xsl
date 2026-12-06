<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader_03TB_ĐK">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>

	<table cellpadding="0" cellspacing="0" width="100%">

			
			<tr>
				<td width="20%">
					<div align="center" style="margin:0; padding:0;">
					       BỘ TÀI CHÍNH <br/>
						TỔNG CỤC THUẾ <br/>
						 ----------------------<br/>
						 Số: <xsl:value-of select="$soTBao"/> /TB-TĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập-Tự do-Hạnh phúc<br/>
					----------oOo----------<br/>
					<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
				<td/>
			</tr>
			<tr>
				<td colspan="3" align="center">
					<br/>
					<b>THÔNG BÁO</b><br/>
					<b><xsl:value-of select="$motaTBao"/></b>
				</td>
			</tr>

	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
			<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
				<xsl:variable name="ttinCQT" select="TBaoThueDTu/TBaoThue/TTinChung/CQT"/>
		<xsl:call-template name="tbaoHeader_03TB_ĐK">
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/> 
		</xsl:call-template>	
		<div>            Kính gửi: <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> - <xsl:value-of select="$NNhanTBaoThue/maNNhan"/></div>
		<div>                           <xsl:value-of select="$NNhanTBaoThue/diaChiNNhan"/></div>
		<div>           Căn cứ Luật Quản lý thuế số 78/2006/QH11 ngày 29/11/2006; Luật số 21/2012/QH12 sửa đổi, bổ sung một số điều của Luật Quản lý thuế ngày 20/11/2012; Luật sửa đổi, bổ sung một số điều của các Luật về thuế số 71/2014/QH13 ngày 26/11/2014 và các văn bản hướng dẫn thi hành;</div>
		<div>           Căn cứ Thông tư số 95/2016/TT-BTC ngày 28/06/2016 của Bộ Tài chính hướng dẫn về đăng ký thuế.</div>
		<div>           Căn cứ hồ sơ chấm dứt hiệu lực mã số thuế của <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> nộp ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/nopNgay,'dd/mm/yyyy')"/></div>
		<div>           <xsl:value-of select="$ttinCQT/tenCQT"/> thông báo <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>, địa chỉ <xsl:value-of select="$NNhanTBaoThue/diaChiNNhan"/> chấm dứt hiệu lực mã số thuế <xsl:value-of select="$NNhanTBaoThue/maNNhan"/> từ ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/tuNgay,'dd/mm/yyyy')"/> .Mã số thuế đã chấm dứt hiệu lực không được sử dụng trong các giao dịch kinh tế theo quy định của Luật Quản lý thuế. </div>
		<div>           Nếu có vướng mắc, xin vui lòng liên hệ theo địa chỉ: <xsl:value-of select="$ndungTBao/boPhanCQT"/></div>
		<div>           Địa chỉ: <xsl:value-of select="$ndungTBao/diaChiCQT"/></div>
		<div>           Số điện thoại: <xsl:value-of select="$ndungTBao/dienThoaiCQT"/></div>
		<div>           Địa chỉ E-mail: <xsl:value-of select="$ndungTBao/emailCQT"/></div>
		<div>           Cơ quan thuế thông báo để <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> được biết và thực hiện./.</div>
		
		
					<table>
							<tr>
						        <td width="50%"/>
						        <td width="10%"/>			
							    <td width="40%" class="align-c">QUYỀN HẠN, CHỨC VỤ CỦA NGƯỜI KÝ </td>
							</tr>

							<tr>
								 <td width="50%"/>
						        <td width="10%"/>	
								<td width="40%" class="align-c"><i>(Ký, ghi rõ họ tên và đóng dấu)</i></td>
							</tr>
					</table>
			<br/>	
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>