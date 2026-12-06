<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_BK_04_1_DKT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td class="align-c"><b>BẢNG KÊ <br/>Các hợp đồng nhà thầu, nhà thầu phụ nước ngoài nộp thuế thông qua Bên Việt Nam </b> 
					<br/><i>(Kèm theo tờ khai mẫu số 04.1-ĐKT)</i>
					</td>
					<td style="width:20% ; vertical-align: top;" rowSpan="4" align="top">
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
				<table class="ttinnnt_table">
				<tr>
					<td colspan="3">Tên người nộp thuế: <xsl:value-of select="$ttkthue/tenNNT"/>
					
					</td>
				</tr>
				<tr>
					<td colspan="3">Mã số thuế (nếu có): <xsl:value-of select="$ttkthue/mst"/>
					 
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
		
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 90/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_BK_04_1_DKT">
		<xsl:with-param name="mauTKhai" select="'BK04.1-ĐKT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		
	  </xsl:call-template>
 	<div class="ndungtkhai_div">
            <div class="content">    
		<table class="tkhai_table">
							  <tr>
								<td class="align-c" rowspan="2"><b>STT</b></td>
								<td class="align-c" rowspan="2"><b>MST được cấp</b></td>
								<td class="align-c" rowspan="2"><b>Số hợp đồng</b></td>
								<td class="align-c" rowspan="2"><b>Ngày hợp đồng</b></td>
								<td class="align-c" rowspan="2"><b>Giá trị hợp đồng (số tiền hoặc tỷ lệ %)</b></td>
								<td class="align-c" rowspan="2"><b>Mã số thuế của nhà thầu nước ngoài, nhà thầu phụ nước ngoài (nếu có)</b></td>
								<td class="align-c" rowspan="2"><b>Tên nhà thầu nước ngoài, nhà thầu phụ nước ngoài</b></td>
								<td class="align-c" colspan="2"><b>Địa điểm tiến hành công việc theo hợp đồng</b></td>
								<td class="align-c" rowspan="2"><b>Thời gian thực hiện hợp đồng</b></td>
								<td class="align-c" rowspan="2"><b>NTNN đề nghị cấp MST (đánh dấu "x")</b></td>
							  </tr>
							<tr>
								<td class="align-c"><b>Xã/Phường/Đặc khu</b></td>
								<td class="align-c"><b>Tỉnh/thành phố</b></td>
							</tr>
						<xsl:for-each select="$tkchinh/NhaThauNN/ChiTietNhaThauNN">
												<xsl:variable name="currentRows" select="position()"/>	
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"> <xsl:value-of select="mSTDuocCap"/></td>
								<td class="align-l"> <xsl:value-of select="soHD"/></td>
								<td class="align-l"> <xsl:value-of select="ihtkk:stringDatetime(ngayHD,'dd/mm/yyyy')"/></td>
								<td class="align-r"> <xsl:value-of select="giaTriHD_text"/><xsl:value-of select="ihtkk:formatNumber(giaTriHD_so)"/>   <xsl:value-of select="ma_loaiTien"/></td>
								<td class="align-c"> <xsl:value-of select="mstNhaThauNN"/></td>
								<td class="align-l"> <xsl:value-of select="tenNhaThauNN"/></td>
								<td class="align-c"> <xsl:value-of select="diaDiemHD/tenQuan"/></td>
								<td class="align-c"> <xsl:value-of select="diaDiemHD/tenTinh"/></td>
								<td class="align-l"> <xsl:value-of select="ihtkk:stringDatetime(thoiGianHD/Tu,'dd/mm/yyyy')"/> - <xsl:value-of select="ihtkk:stringDatetime(thoiGianHD/Den,'dd/mm/yyyy')"/></td>
								<td class="align-c">
									<input type="checkbox" disabled="disabled" style="width:14px;height:14px;vertical-align:middle;margin:0;">
										<xsl:if test="deNghiCapMa13 = 'true' or deNghiCapMa13 = '1'">
											<xsl:attribute name="checked">checked</xsl:attribute>
										</xsl:if>
									</input>
								</td>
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