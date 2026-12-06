<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_02_PBVMT_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: Từ 
                     <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> đến  <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>
                     <!--<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/> -->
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
						<table class="ttinnnt_table" width="100%">
						
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[05] </b>Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07] </b> Mã số thuế: 
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07] </b> Mã số thuế: 
									</td>
								</tr>
								
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
									<td> Ngày:
                                    </td>
								</tr>
							</xsl:if>
								
							<tr>
								<td colspan="3">
									<b>[09]</b> Địa chỉ nơi khai thác khoáng sản khác tỉnh với nơi đóng trụ sở chính: 
                                    <xsl:value-of select="$tkchinh/Header/ct09"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[09a]</b> Phường/xã:  
                                    <xsl:value-of select="$tkchinh/Header/ct09a_ten"/>
								</td>
								<td>
									<b>[09b]</b> Quận/Huyện:  
                                    <xsl:value-of select="$tkchinh/Header/ct09b_ten"/>
								</td>
								<td> <b>[09c] </b>Tỉnh/Thành phố:
                                    <xsl:value-of select="$tkchinh/Header/ct09c_ten"/>
								</td>
							</tr>
							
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_02_PBVMT_TT80">
		<xsl:with-param name="mauTKhai" select="'02/PBVMT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với hoạt động khai thác khoáng sản)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Loại khoáng sản</b></td>
							<td class="align-c" rowspan="2"><b>Số lượng đất đá bốc xúc thải (m3)</b></td>
							<td class="align-c" rowspan="2"><b>Mức phí của đất đá bốc xúc thải</b></td>
							<td class="align-c" colspan="2"><b>Số lượng quặng khoáng sản nguyên khai khai thác</b></td>
							<td class="align-c" rowspan="2"><b>Mức phí theo từng loại khoáng sản</b></td>
							<td class="align-c" rowspan="2"><b>Hệ số tính phí theo phương pháp khai thác</b></td>
							<td class="align-c" rowspan="2"><b>Số phí phải nộp theo quyết toán</b></td>
							<td class="align-c" rowspan="2"><b>Số phí đã kê khai trong năm</b></td>
							<td class="align-c" rowspan="2"><b>Chênh lệch giữa số quyết toán và số đã kê khai</b></td>
						</tr>
						 <tr>
						<td class="align-c"><b>Đơn vị tính</b></td>
						<td class="align-c"><b>Số lượng</b></td>
						
							</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
							<td class="align-c">(8)</td>
							<td class="align-c">(9) = [(3)x(4)x(8)] + [(6)x(7)x(8)]</td>
							<td class="align-c">(10)</td>
							<td class="align-c">((11) = (9) -(10))</td>
						</tr>
						<tr>
						    <td class="align-c"><b>I</b></td>
						    <td class="align-l"><b>Khoáng sản do cơ sở tự khai thác:</b></td>
  						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
							<td/>
							<td/>
          				</tr>
						
	          				<xsl:for-each select="$tkchinh/PhiBVMT/KSDoCSoTuKhaiThac/TTinKhoangSan/KhoangSan">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><xsl:value-of select="tenKhoangSan"/></td>
									
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongDDBXT)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(mucPhiCuaDDBXT)"/></td>
									<td class="align-c"><xsl:value-of select="donViTinh"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(mucPhiTheoTungLoaiKS)"/></td>
									<td class="align-c"><xsl:value-of select="ihtkk:formatNumber(heSoTinhPhi)"/></td>	
								    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soPhiPhaiNopQuyetToan)"/></td>	
								    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soPhiKKTrongNam)"/></td>	
								    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(chenhLech)"/></td>	
								</tr>
							</xsl:for-each>	       				 
						
						<tr>
						    <td class="align-c"><b>II</b></td>
						    <td class="align-l"><b>Khoáng sản do tổ chức thu mua gom nộp thay người khai thác nhỏ lẻ</b></td>
  						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
							<td/>
							<td/>
          				</tr>
						<xsl:for-each select="$tkchinh/PhiBVMT/KSanCoSoThuMuaNopThay/TTinKhoangSan/KhoangSan">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><xsl:value-of select="tenKhoangSan"/></td>
									
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongDDBXT)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(mucPhiCuaDDBXT)"/></td>
									<td class="align-c"><xsl:value-of select="donViTinh"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(mucPhiTheoTungLoaiKS)"/></td>
									<td class="align-c"><xsl:value-of select="ihtkk:formatNumber(heSoTinhPhi)"/></td>	
								    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soPhiPhaiNopQuyetToan)"/></td>	
								    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soPhiKKTrongNam)"/></td>	
								    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(chenhLech)"/></td>	
								</tr>
						</xsl:for-each>							
						<tr>
							
							<td class="align-l" colspan="8"><b>Tổng cộng:</b></td>
					
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhiBVMT/tongSoPhiPhaiNopQuyetToan)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhiBVMT/tongSoPhiKKTrongNam)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/PhiBVMT/tongChenhLech)"/></b></td>
						</tr>
					</table>
				</div>

		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/>
	<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         Chỉ tiêu [09a], [09b], [09c]: kê khai thông tin địa bàn nơi NNT có hoạt động khai thác khoáng sản khác tỉnh với nơi đóng trụ sở chính theo quy định tại Điểm i Khoản 1 Điều 11 Nghị định 126/2020/NĐ-CP ngày 19/10/2020 của Chính phủ. Trường hợp người nộp thuế có hoạt động khai thác khoáng sản trên nhiều huyện thì thực hiện khai vào chỉ tiêu này như sau: </i></div>
				<div><i>        - Nếu Cục Thuế là cơ quan thuế quản lý thu, người nộp thuế khai 01 huyện đại diện nơi có phát sinh hoạt động khai thác khoáng sản.</i></div>
				<div><i>          - Nếu Chi cục Thuế khu vực là cơ quan thuế quản lý thu, người nộp thuế khai 01 huyện đại diện thuộc Chi cục Thuế khu vực nơi có phát sinh hoạt động khai thác khoáng sản. </i></div>
				
<div id="sigDiv"/>
</td>
</tr>
</table>	  
	</xsl:template>		
</xsl:stylesheet>