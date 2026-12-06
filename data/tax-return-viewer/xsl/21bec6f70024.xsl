<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_01SDDNN_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:75%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:25% ; vertical-align: top;" rowSpan="5" align="top">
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
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:100% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<div><b>1. Người nộp thuế </b></div>
			<table class="ttinnnt_table">
				<tr>
					<td>	<b>[04]</b> Tên tổ chức: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td>
				</tr>
				<tr>
					<td> <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
				</tr>
				<tr>
					<td> <b>[06]</b> Địa chỉ trụ sở:</td>
				</tr>
				<tr>
					<td><b>[06.1]</b> Số nhà: <xsl:value-of select="$tkchinh/DiaChiTruSo/ct06_1"/></td>
					<td><b>[06.2]</b> Đường/phố: <xsl:value-of select="$tkchinh/DiaChiTruSo/ct06_2"/></td>
				</tr>
				<tr>
					<td><b>[06.3]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/DiaChiTruSo/ct06_3"/></td>
					<td><b>[06.4]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$tkchinh/DiaChiTruSo/ct06_4_ten"/>	</td>
				</tr>
				<tr>
					<td><b>[06.5]</b>Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>				</td>
					<td><b>[06.6]</b>  Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>					</td>
				</tr>
				<tr>
					<td><b>2. Đại lý thuế (nếu có)</b></td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="2"><b>[07]</b> Tên đại lý thuế: 	</td>
					</tr>
					<tr>
						<td colspan="2"><b>[08]</b> Mã số thuế: 	</td>
					</tr>
					<tr>
						<td><b>[09]</b>  Hợp đồng đại lý thuế: Số                          </td>
						<td> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="2">
							<b>[07]</b> Tên đại lý thuế (nếu có): 
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08]</b> Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[09]</b>  Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_01SDDNN_TT80">
		<xsl:with-param name="mauTKhai" select="'01/SDDNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với tổ chức có đất chịu thuế)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            <div><b>3. Tính thuế:</b></div>
				<table>
			<tr>
				<td>
					<table class="tkhai_table">
								 <thead>
								  <tr>
								   <!-- <td rowspan="2" class="align-c"><b>STT</b></td> -->
								   <td colspan="6" class="align-c"><b>Địa chỉ thửa đất</b></td>
								   <td rowspan="2" class="align-c"><b>Thửa đất số</b></td>
								   <td rowspan="2" class="align-c"><b>Tờ bản đồ số</b></td>
								   <td rowspan="2" class="align-c"><b>Diện tích (ha)</b></td>
								   <td rowspan="2" class="align-c"><b>Loại đất</b></td>
								   <td rowspan="2" class="align-c"><b>Hạng đất</b></td>
								   <td rowspan="2" class="align-c"><b>Định suất thuế (kg thóc/ha)</b></td>
								   <td rowspan="2" class="align-c"><b>Thuế tính bằng thóc (kg)</b></td>
								  </tr>
								  <tr>
								   <td class="align-c"><b>Số nhà</b></td>
								   <td class="align-c"><b>Đường/ phố</b></td>
								   <td class="align-c"><b>Tổ/thôn</b></td>
								   <td class="align-c"><b>Xã/Phường/Đặc khu</b></td>
								   <td class="align-c"><b>Quận/huyện</b></td>
								   <td class="align-c"><b>Tỉnh/Thành phố</b></td>
								  </tr>
								  <tr>
								   <td colspan="3" class="align-c"><b>[10.1]</b></td>
								   <td class="align-c"><b>[10.2]</b></td>
								   <td class="align-c"><b>[10.3]</b></td>
								   <td class="align-c"><b>[10.4]</b></td>
								   <td class="align-c"><b>[11]</b></td>
								   <td class="align-c"><b>[12]</b></td>
								   <td class="align-c"><b>[13]</b></td>
								   <td class="align-c"><b>[14]</b></td>
								   <td class="align-c"><b>[15]</b></td>
								   <td class="align-c"><b>[16]</b></td>
								   <td class="align-c"><b>[17]</b></td>
								  </tr>
								 </thead>
						<xsl:for-each select="$tkchinh/TinhThue/CtietTinhThue">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<!-- <td class="align-c"><xsl:value-of select="$currentRows"/></td> -->
								<td class="align-l"><xsl:value-of select="ct10_1"/></td>
								<td class="align-l"><xsl:value-of select="ct10_2"/></td>
								<td class="align-l"><xsl:value-of select="ct10_3"/></td>
								<td class="align-l"><xsl:value-of select="ct10_4_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct10_5_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct10_6_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct11"/></td>
								<td class="align-l"><xsl:value-of select="ct12"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
								<td class="align-l"><xsl:value-of select="ct14_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct15_ten"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct17)"/></td>
	         				</tr>	
						</xsl:for-each>
						<!-- <tr>
							<td data-ix-endtag="1"/>
							<td colspan="6" class="align-c"><b>Tổng cộng:</b></td>
							<td data-ix-endtag="1"/>
							<td data-ix-endtag="1"/>
							<td data-ix-endtag="1"/>
							<td data-ix-endtag="1"/>
							<td data-ix-endtag="1"/>
							<td data-ix-endtag="1"/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/tong_ct17)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/tong_ct17a)"/></b></td>
						</tr> -->
					</table>
					  </td>
				  </tr>
				  </table>
				<table class="ttinnnt_table">
					<tr>
					     <td> <b>[18]</b> Thời điểm bắt đầu sử dụng đất:  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TinhThue/ct18,'dd/mm/yyyy')"/></td>
				    </tr>
					<tr>
					     <td> <b>[19]</b> Thời điểm thay đổi diện tích đất:  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TinhThue/ct19,'dd/mm/yyyy')"/></td>
				    </tr>
					<tr>
					     <td> <b>[20]</b> Thuế được miễn, giảm:  <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct20)"/> kg.</td>
				    </tr>
					<tr>
					     <td> <b>[21]</b> Thuế phải nộp tính bằng thóc (<b>[21]</b> = <b>[17]</b> – <b>[20]</b>):  <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct21)"/> kg.</td>
				    </tr>
					<tr>
					     <td> <b>[22]</b> Giá thóc tính thuế (đồng/kg):  <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct22)"/></td>
				    </tr>
					<tr>
					     <td> <b>[23]</b> Thuế phải nộp tính bằng tiền (<b>[23]</b> = <b>[21]</b> x <b>[22]</b>):  <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct23)"/> đồng.</td>
				    </tr>
			</table>
				
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>