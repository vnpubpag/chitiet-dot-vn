<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_PL_07_XN_NPT_TNCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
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
				<tr>
						<td class="tentkhai">
							BẢNG KÊ KHAI VỀ NGƯỜI PHẢI TRỰC TIẾP NUÔI DƯỠNG						
							
						</td>
						
					</tr>
					
				<tr>
				<td><br/><b>I. Thông tin chung</b></td>
				</tr>
				<tr>
				<td>[1] Họ và tên người nộp thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/tenNNT"/> </td>
				</tr>
				<tr>
				<td>[2] Mã số thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/mst"/> </td>
				</tr>
					<tr>
				<td>[3] Nơi cấp: </td>
				</tr>
				<tr>
				<td>[4] Nơi ở hiện tại: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/BK_07_XN_NPT_TNCN/DiaChiHienTai_NNT/soNha"/>, 
				<xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/BK_07_XN_NPT_TNCN/DiaChiHienTai_NNT/tenPhuong"/>, 
				<xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/BK_07_XN_NPT_TNCN/DiaChiHienTai_NNT/tenTinh"/>
				
				</td>
				</tr>
				<tr/>
				</table>
		</div>	
	</xsl:template>
 <xsl:template name="tkhaiFooter_07_XN_NPT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<div class="footer_div">
		<table>
			<tr>
				
				<td width="30%"/>
				<td width="35%"/>
				<td width="35%" class="align-c">
				
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				
				<td width="30%"/>
				<td width="35%"/>
				<xsl:if test="$kskthue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI LÀM ĐƠN</b>
					<br/>
					<i>Ký, ghi rõ họ tên/ xác nhận<br/> điện tử</i>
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
		<xsl:variable name="PL" select="HSoThueDTu/HSoKhaiThue/PLuc/BK_07_XN_NPT_TNCN"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 90/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_PL_07_XN_NPT_TNCN">
		<xsl:with-param name="mauTKhai" select="'07/XN-NPT-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		
	  </xsl:call-template>
 	<div class="ndungtkhai_div">
            <div class="content">  
			<div>       Tôi kê khai những người phụ thuộc sau đây đang sống cùng tôi và tôi có nghĩa vụ nuôi dưỡng theo quy định tại điểm đ khoản 2 Điều 47 Nghị định số 253/2026/NĐ-CP quy định chi tiết một số điều và biện pháp để tổ chức, hướng dẫn thi hành Luật Thuế thu nhập cá nhân:</div>
		<table class="tkhai_table">
							  <tr>
								<td class="align-c"><b>STT</b></td>
								<td class="align-c"><b>Họ và tên người phụ thuộc</b></td>
								<td class="align-c"><b>Ngày, tháng, năm sinh</b></td>
								<td class="align-c"><b>Số định danh cá nhân/Mã số thuế/Hộ chiếu</b></td>
								<td class="align-c"><b>Quan hệ với người nộp thuế </b></td>
								
								<td class="align-c"><b>Nơi ở hiện tại của người phụ thuộc</b></td>
								<td class="align-c"><b>Tỷ lệ suy giảm khả năng lao động (%)</b></td>
								<td class="align-c"><b>Thu nhập bình quân tháng trong năm (đồng)</b></td>
								
							  </tr>
						<xsl:for-each select="$PL/BK_NPT/ChiTiet_BK">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"> <xsl:value-of select="hoTenNPT"/></td>
								<td class="align-l"> <xsl:value-of select="ngaySinh"/></td>
								<td class="align-l"> 
								<xsl:if test="normalize-space(soDinhDanh) != ''"> 
								<xsl:value-of select="soDinhDanh"/>
								</xsl:if>
								<xsl:if test="normalize-space(soHoChieu) != ''">
								<xsl:value-of select="soHoChieu"/>
								</xsl:if>
								</td>
								<td class="align-c"> <xsl:value-of select="tenQuanHe"/></td>
								
								<td class="align-c"> <xsl:value-of select="soNha"/>, <xsl:value-of select="tenPhuong"/>, <xsl:value-of select="tenTinh"/></td>	
								<td class="align-c"> <xsl:value-of select="tyLeSuyGiam"/></td>
								<td class="align-r"> <xsl:value-of select="ihtkk:formatNumber(thuNhapBQThang)"/></td>
								
								</tr>
								</xsl:for-each>
							   
		
</table>
<table>
<tr>
<td><br/><b>II. Hồ sơ tài liệu đính kèm (nếu có)</b></td>
</tr>

<xsl:for-each select="$PL/HSoDinhKem/ChiTiet_HSoDK">
								<xsl:variable name="currentRows" select="position()"/>
						 <tr>
						 
						 <td class="align-l"><xsl:value-of select="tenHSDK"/></td>
						 </tr>
						 </xsl:for-each>
</table>
  </div>
</div>  
	<div>        Tôi cam đoan những nội dung kê khai trên là đúng sự thật và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</div>
<table style="page-break-inside: avoid;width:100%">
<tr>

<td>	  	
<xsl:call-template name="tkhaiFooter_07_XN_NPT">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table> 

</xsl:template>		
</xsl:stylesheet>