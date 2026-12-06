<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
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
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_04_GTGT_TT89">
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
					<td class="align-c"><b>[01a]</b> Tên hoạt động kê khai riêng: <xsl:value-of select="$tkchinh/Header/ct01a_Ten"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: Lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X]   <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ]   <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			
			</table>
						<br/>
						<table class="ttinnnt_table" width="100%">
						
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế:</b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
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
										<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):
										</b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07]</b> Mã số thuế:
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số<xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07]</b> Mã số thuế:
									</td>
								</tr>
								
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  
                                    </td>
									<td> Ngày:
                                    </td>
								</tr>
							</xsl:if>
								<tr>
								<td colspan="3">
									<b>[09]</b> Tên đơn vị phụ thuộc/địa điểm kinh doanh của hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính: 
                                    <xsl:value-of select="$tkchinh/Header/ct09"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[10]</b> Mã số thuế đơn vị phụ thuộc/Mã số địa điểm kinh doanh:
                                    <xsl:value-of select="$tkchinh/Header/ct10"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[11]</b> Địa chỉ nơi có hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính: 
                                    <xsl:value-of select="$tkchinh/Header/ct11"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[11a]</b> Xã/ phường/đặc khu  
                                    <xsl:value-of select="$tkchinh/Header/ct11a_ten"/>
								</td>
								<td> <b>[11c] </b>Tỉnh/Thành phố:
                                    <xsl:value-of select="$tkchinh/Header/ct11c_ten"/>
								</td>
							</tr>
							
						</table>
					
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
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
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader_04_GTGT_TT89">
		<xsl:with-param name="mauTKhai" select="'04/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với người nộp thuế tính thuế theo phương pháp trực tiếp trên doanh thu)'"/>
	 </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		
		  <div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
											<b>	Địa chỉ nơi có bất động sản cùng tỉnh hoặc khác tỉnh nơi người nộp thuế đóng trụ sở chính</b>

												<table class="bank-account-table" style="width:100%; border-collapse:collapse; margin:5px 0 10px 0;">

													<tr>
														<th style="border:1px solid #666; padding:5px; width:8%; text-align:center; font-size:20px; font-weight:bold;">
															STT
														</th>
														<th style="border:1px solid #666; padding:5px; width:27%; text-align:center; font-size:20px; font-weight:bold;">
															Địa chỉ
														</th>
														<th style="border:1px solid #666; padding:5px; width:30%; text-align:center; font-size:20px; font-weight:bold;">
															Tỉnh/Thành phố
														</th>
														<th style="border:1px solid #666; padding:5px; width:35%; text-align:center; font-size:20px; font-weight:bold;">
															Xã/phường/đặc khu
														</th>
													</tr>

													<xsl:choose>

														<!-- Có đủ điều kiện và có dữ liệu tài khoản -->
														<xsl:when test="$tkchinh/Header/batDongSan = '1'">

															<xsl:for-each select="$tkchinh/Header/DiaChiBds/CTietDiaChiBds">
																<tr>
																	<td style="border:1px solid #666; padding:5px; text-align:center;">
																		<xsl:value-of select="position()"/>
																	</td>

																	<td style="border:1px solid #666; padding:5px;">
																		<xsl:value-of select="diaChi"/>
																	</td>

																	<td style="border:1px solid #666; padding:5px;">
																		<xsl:value-of select="tenTinh"/>
																	</td>

																	<td style="border:1px solid #666; padding:5px;">
																		<xsl:value-of select="tenXa"/>
																	</td>
																</tr>
															</xsl:for-each>

														</xsl:when>

														<!-- Không đủ điều kiện hoặc không có dữ liệu -->
														<xsl:otherwise>
															<tr>
																<td style="border:1px solid #666; padding:4px; text-align:center; height:25px;">
																	1
																</td>

																<td style="border:1px solid #666; padding:5px; height:18px;"/>

																<td style="border:1px solid #666; padding:5px; height:18px;"/>

																<td style="border:1px solid #666; padding:5px; height:18px;"/>
															</tr>
														</xsl:otherwise>

													</xsl:choose>

												</table>
											</div>
		  
		  
		  
		  
		  
		<!-- <div> &#160;&#160;&#160;&#160;<b>Địa chỉ nơi có bất động sản cùng tỉnh hoặc khác tỉnh nơi người nộp thuế đóng trụ sở chính</b> </div>	<br/>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
					        <td class="align-c" rowspan="2"><b>Địa chỉ</b></td>
				            <td class="align-c" rowspan="2"><b>Tỉnh/Thành phố</b></td>
				            <td class="align-c" rowspan="2"><b>Xã/phường/đặc khu</b></td>
				            </tr>
			         
				        
				        <xsl:for-each select="$tkchinh/Header/DiaChiBds/CTietDiaChiBds">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>

                        <td class="align-l"><xsl:value-of select="diaChi"/></td>
                        <td class="align-l"><xsl:value-of select="tenTinh"/></td>
                        <td class="align-l"><xsl:value-of select="tenXa"/></td>
                    </tr>
	         					
	         				
	         		</xsl:for-each>	
				        
				        
				        	</table> -->
		
		
		<div> <b>A. Khai thuế theo phương pháp trực tiếp trên doanh thu/khai thuế đối với hoạt động bán tài sản bảo đảm thi hành án của Cơ quan thi hành án /khai thuế đối với trường hợp đề nghị cơ quan thuế cấp hóa đơn điện tử theo từng lần phát sinh là hóa đơn bán hàng theo quy định của pháp luật về hóa đơn điện tử:</b> </div>	
							<br/>
		<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		 <table class="tkhai_table">
             <tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Nhóm ngành</b></td>
				<td class="align-c" colspan="2"><b>Doanh thu chịu thuế giá trị gia tăng </b></td>
				<td class="align-c" colspan="2"><b>Thuế giá trị gia tăng phải nộp</b></td>
			 </tr>
			  <tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c" colspan="2"><b>(3)</b></td>
				<td class="align-c" colspan="2"><b>(4)</b></td>
			
			 </tr>
			 <tr>
				<td class="align-c">1</td>
				<td class="align-l">Phân phối, cung cấp hàng hoá ([23]=[22]x1%)</td> 
				<td class="align-c">[22]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/PPhoiCCapHHoa/ct22)"/></td> 
				<td class="align-c">[23]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/PPhoiCCapHHoa/ct23)"/></td> 
			</tr>
			 <tr>
				<td class="align-c">2</td>
				<td class="align-l">Dịch vụ, xây dựng không bao thầu nguyên vật liệu
([25]=[24]x5%)
</td>
				<td class="align-c">[24]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DVuXDungKoBaoThauNVL/ct24)"/></td> 
				<td class="align-c">[25]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DVuXDungKoBaoThauNVL/ct25)"/></td> 
			</tr>
			 <tr>
				<td class="align-c">3</td>
				<td class="align-l">Sản xuất, vận tải, dịch vụ có gắn với hàng hoá, xây dựng có bao thầu nguyên vật liệu ([27]=[26]x3%)</td>
				<td class="align-c">[26]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HHoaXDungCoBaoThauNVL/ct26)"/></td> 
				<td class="align-c">[27]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HHoaXDungCoBaoThauNVL/ct27)"/></td> 
			</tr>
			<tr>
				<td class="align-c">4</td>
				<td class="align-l">Hoạt động kinh doanh khác ([29]=[28]x2%)</td>
				<td class="align-c">[28]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HDongKDoanhKhac/ct28)"/></td> 
				
				<td class="align-c">[29]<xsl:if test="$tkchinh/khaiRiengThuHo = 'true' or $tkchinh/khaiRiengThuHo = '1'">10%</xsl:if> <xsl:if test="$tkchinh/khaiRiengThuHo = 'false' or $tkchinh/khaiRiengThuHo = '0'">2%</xsl:if> </td>
		
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HDongKDoanhKhac/ct29)"/></td> 
			</tr>
			<tr>
				<td class="align-c">5</td>
				<td class="align-l">Doanh thu và số thuế phải nộp ([30]=[22]+[24]+[26]+[28]; [31]=[23]+[25]+[27]+[29])</td>
				<td class="align-c">[30]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DoanhThuVaSoThuePNop/ct30)"/></td> 
				<td class="align-c">[31]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DoanhThuVaSoThuePNop/ct31)"/></td> 
			</tr>
		</table>	
<div class="ghichu">	
                <div>Tổng doanh thu không chịu thuế [21a]: 
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct21a !=''">
                 <xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/ct21a)"/> 
                </xsl:if>
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct21a =''">
                ......................................
                </xsl:if>
                Đồng Việt Nam.</div>
				<div>Tổng doanh thu chịu thuế suất 0% [21b]: 
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct21b !=''">
                 <xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/ct21b)"/> 
                </xsl:if>
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct21b =''">
                ......................................
                </xsl:if>
                Đồng Việt Nam.</div>
				<div>Tổng doanh thu chịu thuế ([30a] = [21b]+[30]): 
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct30a !=''">
                 <xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/ct30a)"/> 
                </xsl:if>
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct30a =''">
                ......................................
                </xsl:if>
                Đồng Việt Nam.</div>
                <div>Tổng doanh thu ([32] =[21]+[30]):
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct32 !=''">
                 <xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/ct32)"/> 
                </xsl:if>
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct32 =''">
                ......................................
                </xsl:if>
                Đồng Việt Nam.
				
				</div>
				
				
   </div>	
   
   <div> <b>B. Khai riêng đối với khoản thu hộ do cơ quan nhà nước có thẩm quyền giao/khai thuế theo phương pháp khấu trừ thuế đối với tổ chức khấu trừ, nộp thay số thuế đã khấu trừ và tổ chức khai thuế thay, nộp thay thuế/khai thuế đối với trường hợp đề nghị cơ quan thuế cấp hóa đơn điện tử theo từng lần phát sinh là hóa đơn giá trị gia tăng theo quy định của pháp luật về hóa đơn điện tử:</b> </div>	<br/>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="1"><b>STT</b></td>
					        <td class="align-c" rowspan="1"><b>Khoản thu hộ</b></td>
				            <td class="align-c" rowspan="1"><b>Doanh thu chưa có thuế giá trị gia tăng</b></td>
				            <td class="align-c" rowspan="1"><b>Thuế suất</b></td>
				            <td class="align-c" rowspan="1"><b>Thuế giá trị gia tăng phải nộp</b></td>
				            </tr>
				        <tr>
				            <td class="align-c"><b>(1)</b></td>
				           <td class="align-c"><b>(2)</b></td>
				           <td class="align-c"><b>[33]</b></td>
				           <td class="align-c"><b>[34]</b></td>
				           <td class="align-c"><b>[35]= [33]x[34]</b></td>
				</tr>
				        <xsl:for-each select="$tkchinh/KhaiRiengDoiVoiKhoanThuHo/KhoanThuHoCTGTGT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="khoanThuHoChiuThueGTGT"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct33)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct34)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct35)"/></td>
								</tr>	
								</xsl:for-each>	
								<tr>
								<td/>
								<td class="align-l">Doanh thu và số thuế phải nộp ([36]=∑[33]]; [37]=∑[35])</td>
							<td class="align-r"><b>[36]</b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiRiengDoiVoiKhoanThuHo/DoanhThuVaSoThuePhaiNop/ct36)"/></td>
								<td/>
							<td class="align-r"><b>[37]</b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiRiengDoiVoiKhoanThuHo/DoanhThuVaSoThuePhaiNop/ct37)"/></td>
	         				</tr>	
	         		
				        	</table>
   			
	    </div>
       </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/> 
		<div id="sigDiv"/>
</td></tr>
</table>	
	</xsl:template>		
</xsl:stylesheet>