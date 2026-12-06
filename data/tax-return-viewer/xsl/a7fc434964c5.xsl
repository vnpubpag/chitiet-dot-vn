<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc_01_1_PL_CNKD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			
			<table>

				
				
				<tr>
					<td style="width:90%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
            <td style="width:10% vertical-align: top;" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b><br>
									
									</br><xsl:value-of select="$mauTKhai"/>
								</b>
                    </div>
						</div>
					</td>
            </tr>
				
				
				<tr>
					<td class="bketitle" colspan="3">
						<b><br/>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				
				<tr>
					<td class="align-c" colspan="3">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung: lần thứ: [ ]
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung: [X] lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						[04] <b>Tên người nộp thuế </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">[05] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
                    <td>
                        [06] Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        [07] Số điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                    </td>
                </tr>
				<tr>
							<td>[08]<b> Tên Tổ chức khai thuế thay (nếu có):</b>
						</td>
				</tr>
				<tr>
						<td class="align-l">
							[09] Mã số thuế:</td>
				</tr>
					<tr>
						<td colspan="3">
							<br/>
							[10]<b> Tên đại lý thuế (nếu có):  </b>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[11] Mã số thuế: </td>
					</tr>

			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_PL92">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue"/>
	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những thông tin đã khai./. </span>
	<div class="footer_div">
		<table width="100%">
			<tr>
				<td/>
				<td/>
				<td>                         Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></td>
			</tr>
			<tr>
				<td width="30%">
				<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
					<td colspan="1" width="25%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>

				<td colspan="1" width="45%" align="center">
				<b>NGƯỜI NỘP THUẾ hoặc  <br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				
				<td>
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				
				<td>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
		
					<td class="align-c">
					
				
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
			
				
			</tr>
	
			<tr>
				
				<td/>
				<td/>
				<td class="align-c">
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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'()'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_PL_CNKD">	
		<xsl:variable name="pl01_1" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_PL_CNKD"/>
			<xsl:call-template name="tkhaiHeader-pluc_01_1_PL_CNKD">
		<xsl:with-param name="mauTKhai" select="'01-1/PL-CNKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢN XÁC ĐỊNH SỐ THUẾ ĐƯỢC MIỄN THEO NGHỊ QUYẾT SỐ 406/NQ-UBTVQH15'"/>
		<xsl:with-param name="ghiChuPL" select="''"/>
	  </xsl:call-template>
	  
			<div class="ndungtkhai_div">	
			<div class="content">
			
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div> 
					
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="1"><b>STT</b></td>
							<td class="align-c" rowspan="1"><b>Chỉ tiêu</b></td>
							<td class="align-c" rowspan="1"><b>Mã chỉ tiêu</b></td>
							<td class="align-c" rowspan="1"><b>Số tiền thuế phát sinh phải nộp</b></td>
							<td class="align-c" rowspan="1"><b>Số tiền thuế được miễn</b></td>
							<td class="align-c" rowspan="1"><b>Số thuế phải nộp sau miễn thuế</b></td>
						</tr>
						 <tr>
						    <td class="align-c"><b>1</b></td>
						    <td class="align-l"><b>Tổng số thuế GTGT</b></td>
							<td class="align-c"><b>[12]</b></td>
						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueGTGT/ct12_1)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueGTGT/ct12_2)"/></b></td>
						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueGTGT/ct12_3)"/></b></td>
          				 </tr>	
						<tr>
						    <td class="align-c"><b>2</b></td>
						    <td class="align-l"><b>Tổng số thuế TNCN</b></td>
							<td class="align-c"><b>[13]</b></td>
						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTNCN/ct13_1)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTNCN/ct13_2)"/></b></td>
						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTNCN/ct13_3)"/></b></td>
          				 </tr>							 
					     <tr>
						    <td class="align-c"><b>3</b></td>
						    <td class="align-l"><b>Tổng số thuế TTĐB</b></td>
							<td class="align-c"><b>[14]</b></td>
  						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTTDB/tong_ct14_1)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTTDB/tong_ct14_2)"/></b></td>
						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTTDB/tong_ct14_3)"/></b></td>
          				 </tr>
						 <tr>
						    <td/>
						    <td class="align-l"><i>Trong đó</i></td>
							<td/>
  						    <td/>
						    <td/>
							<td/>
          				 </tr>
							<xsl:for-each select="$pl01_1/ThueTTDB/CTietThueTTDB">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct14_ten"/></td>
							  <td/>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14_1)"/></td>
      						  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14_2)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14_3)"/></td>				
							  </tr>
						</xsl:for-each>			
						  <tr>
						    <td class="align-c"><b>4</b></td>
						    <td class="align-l"><b>Tổng số thuế Tài nguyên</b></td>
							<td class="align-c"><b>[15]</b></td>
  						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTAIN/tong_ct15_1)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTAIN/tong_ct15_2)"/></b></td>
						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueTAIN/tong_ct15_3)"/></b></td>
          				 </tr>
						 <tr>
						    <td/>
						    <td class="align-l"><i>Trong đó</i></td>
							<td/>
  						    <td/>
						    <td/>
							<td/>
          				 </tr>
							<xsl:for-each select="$pl01_1/ThueTAIN/CTietThueTAIN">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct15_ten"/></td>
							  <td/>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15_1)"/></td>
      						  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15_2)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15_3)"/></td>				
							  </tr>
						</xsl:for-each>			
						  <tr>
						    <td class="align-c"><b>5</b></td>
						    <td class="align-l"><b>Tổng số Thuế BVMT</b></td>
							<td class="align-c"><b>[16]</b></td>
  						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueBVMT/tong_ct16_1)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueBVMT/tong_ct16_2)"/></b></td>
						    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1/ThueBVMT/tong_ct16_3)"/></b></td>
          				 </tr>
						 <tr>
						    <td/>
						    <td class="align-l"><i>Trong đó</i></td>
							<td/>
  						    <td/>
						    <td/>
							<td/>
          				 </tr>
							<xsl:for-each select="$pl01_1/ThueBVMT/CTietThueBVMT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct16_ten"/></td>
							  <td/>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16_1)"/></td>
      						  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16_2)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16_3)"/></td>				
							  </tr>
						</xsl:for-each>			
						  
					</table>
</div>
</div>
<xsl:call-template name="tkhaiFooter_PL92">
	</xsl:call-template>
	</xsl:if><table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>