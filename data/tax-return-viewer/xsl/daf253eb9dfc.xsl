<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_DKT_BK06">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td class="align-c"><b>BẢNG KÊ<br/>Góp vốn của tổ chức, cá nhân</b> 
					<br/><i>(Kèm theo tờ khai mẫu số &lt;01-ĐKT &gt; hoặc &lt;08-MST&gt;)</i>
					</td>
					<td style="width:23% ; vertical-align: top;" rowSpan="4" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số:<b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>				
			</table>
			<br/>
				<table class="ttinnnt_table">
				<tr>
					<td colspan="3">Tên người nộp thuế: <xsl:value-of select="$ttkthue/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">Mã số thuế (nếu có):<xsl:value-of select="$ttkthue/mst"/>
					</td>
				</tr>
				
			</table>
			
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_pluc_01_BK_105">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<div class="footer_div">
		<table>
			<tr>
				<td width="35%" class="align-c">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/>tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/>năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:

				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc <br/>
					ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
					<br/>
					<i>Ký, ghi rõ họ tên và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template> 
  
<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="PL" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_06_01_DK_TCT"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 90/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_01_DKT_BK06">
		<xsl:with-param name="mauTKhai" select="'BK06-ĐKT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		
	  </xsl:call-template>
 	<div class="ndungtkhai_div">
            <div class="content">    
		<table class="tkhai_table">
							  <tr>
								<td class="align-c" rowspan="2"><b>STT</b></td>
								<td class="align-c" rowspan="2"><b>Tên tổ chức, cá nhân góp vốn vào người nộp thuế</b></td>
								<td class="align-c" rowspan="2"><b>Quốc tịch đối với cá nhân góp vốn</b></td>
								<td class="align-c" colspan="3"><b>Địa chỉ trụ sở của tổ chức góp vốn</b></td>
								<td class="align-c" rowspan="2"><b>Số tiền (VNĐ)</b></td>
								<td class="align-c" rowspan="2"><b>Mã số thuế (nếu có)</b></td>
								<td class="align-c" rowspan="2"><b>Số giấy phép thành lập và hoạt động hoặc quyết định thành lập của tổ chức góp vốn </b></td>
								<td class="align-c" rowspan="2"><b>Số CMND/CCCD của cá nhân góp vốn</b></td>
							  </tr>
							  <tr>
								<td class="align-c"><b>Số nhà, đường phố (thôn, xóm)</b></td>
								<td class="align-c"><b>Xã/Phường/Đặc khu</b></td>
								
								<td class="align-c"><b>Tỉnh/thành phố</b></td>
							  </tr>
						<xsl:for-each select="$PL/GopVonToChucCaNhan/ChiTietGopVonToChucCaNhan">
									<xsl:variable name="currentRows" select="position()"/>	
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"> <xsl:value-of select="tenToChucCaNhan"/></td>
								<td class="align-c"> <xsl:value-of select="tenQuocTich"/></td>
								<td class="align-l"> <xsl:value-of select="soNha"/></td>
								<td class="align-c"> <xsl:value-of select="tenPhuong"/></td>
								
								<td class="align-c"> <xsl:value-of select="tenTinh"/></td>
								<td class="align-r"> <xsl:value-of select="ihtkk:formatNumber(soTien)"/></td>
								<td class="align-c"> <xsl:value-of select="mst"/></td>
								<td class="align-c"> <xsl:value-of select="soGiayPhepThanhLap"/></td>
								<td class="align-c"> <xsl:value-of select="soGTTT"/></td>
								</tr>
								</xsl:for-each>
							   
		
</table>
  </div>
</div>  
	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter_pluc_01_BK_105">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table> 

</xsl:template>		
</xsl:stylesheet>